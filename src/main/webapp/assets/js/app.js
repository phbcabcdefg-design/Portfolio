/*
 * app.js — comportamentos da interface.
 * Sem dependências. Cada módulo se ativa apenas se o seu HTML existir na página
 * e nenhum deles é necessário para ler o conteúdo (melhoria progressiva).
 */
(() => {
  'use strict';

  const root = document.documentElement;
  const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)');
  const finePointer = window.matchMedia('(hover: hover) and (pointer: fine)');

  const $ = (selector, scope = document) => scope.querySelector(selector);
  const $$ = (selector, scope = document) => Array.from(scope.querySelectorAll(selector));
  const pad = (n) => String(n).padStart(2, '0');
  const onFrame = (fn) => {
    let queued = false;
    return (...args) => {
      if (queued) return;
      queued = true;
      requestAnimationFrame(() => { queued = false; fn(...args); });
    };
  };

  /* ---------- Header: ganha fundo ao rolar ---------- */
  function initHeader() {
    const header = $('[data-header]');
    if (!header) return;
    const update = onFrame(() => header.classList.toggle('is-scrolled', window.scrollY > 24));
    window.addEventListener('scroll', update, { passive: true });
    update();
  }

  /* ---------- Revelação ao rolar ---------- */
  function initReveal() {
    const items = $$('[data-reveal]');
    if (!items.length) return;
    if (!('IntersectionObserver' in window)) {
      items.forEach((el) => el.classList.add('is-revealed'));
      return;
    }
    const observer = new IntersectionObserver((entries) => {
      entries.forEach((entry) => {
        if (!entry.isIntersecting) return;
        entry.target.classList.add('is-revealed');
        observer.unobserve(entry.target);
      });
    }, { rootMargin: '0px 0px -6% 0px', threshold: 0.05 });
    items.forEach((el) => observer.observe(el));
  }

  /* ---------- Luz que acompanha o ponteiro nas bordas dos cards ---------- */
  function initPointerGlow() {
    if (!finePointer.matches) return;
    const move = onFrame((event) => {
      const target = event.target.closest && event.target.closest('.post-card, .tile');
      if (!target) return;
      const box = target.getBoundingClientRect();
      target.style.setProperty('--mx', `${event.clientX - box.left}px`);
      target.style.setProperty('--my', `${event.clientY - box.top}px`);
    });
    document.addEventListener('pointermove', move, { passive: true });
  }

  /* ---------- Imagens: esqueleto enquanto carrega, fallback se quebrar ---------- */
  function initImages() {
    $$('.media').forEach((media) => {
      const img = $('img', media);
      if (!img) return;
      if (img.complete) {
        if (img.naturalWidth === 0) media.classList.add('is-broken');
        return;
      }
      media.classList.add('is-pending');
      img.addEventListener('load', () => media.classList.remove('is-pending'), { once: true });
      img.addEventListener('error', () => {
        media.classList.remove('is-pending');
        media.classList.add('is-broken');
      }, { once: true });
    });
  }

  /* ---------- Hero: cenas, progresso, pausa, swipe, parallax discreto ---------- */
  function initHero() {
    const hero = $('[data-hero]');
    if (!hero) return;

    const slides = $$('.hero__slide', hero);
    const segments = $$('[data-hero-go]', hero);
    const total = slides.length;

    // Imagem grande e horizontal vira cenário nítido; as demais ficam como pôster.
    slides.forEach((slide) => {
      const img = $('.hero__backdrop', slide);
      if (!img) return;
      const evaluate = () => {
        if (img.naturalWidth >= 1400 && img.naturalWidth / img.naturalHeight >= 1.4) {
          slide.classList.add('is-wide');
        }
      };
      const fallback = () => {
        slide.classList.remove('has-image');
        $$('.hero__media, .hero__poster', slide).forEach((node) => node.remove());
      };
      if (img.complete) { img.naturalWidth ? evaluate() : fallback(); }
      else {
        img.addEventListener('load', evaluate, { once: true });
        img.addEventListener('error', fallback, { once: true });
      }
    });

    if (!reduceMotion.matches) {
      const shift = onFrame(() => {
        const y = window.scrollY;
        if (y < window.innerHeight * 1.2) hero.style.setProperty('--hero-shift', `${(y * 0.18).toFixed(1)}px`);
      });
      window.addEventListener('scroll', shift, { passive: true });
    }

    if (total < 2) return;

    const live = $('[data-hero-live]', hero);
    const current = $('[data-hero-current]', hero);
    const toggle = $('[data-hero-toggle]', hero);
    const autoplay = !reduceMotion.matches;
    let index = 0;
    let userPaused = false;
    let hovering = false;
    let focusing = false;

    hero.classList.toggle('is-static', !autoplay);

    const refreshPause = () => {
      hero.classList.toggle('is-paused', userPaused || hovering || focusing || document.hidden);
    };

    const go = (next, { announce = false } = {}) => {
      next = (next + total) % total;
      if (next === index && slides[next].classList.contains('is-active')) return;
      slides.forEach((slide, i) => {
        const active = i === next;
        slide.classList.toggle('is-active', active);
        slide.toggleAttribute('inert', !active);
      });
      segments.forEach((seg, i) => {
        seg.classList.toggle('is-active', i === next);
        seg.classList.toggle('is-done', i < next);
        seg.setAttribute('aria-current', i === next ? 'true' : 'false');
      });
      if (current) current.textContent = pad(next + 1);
      if (announce && live) {
        const title = $('.hero__title', slides[next]);
        live.textContent = `Publicação ${next + 1} de ${total}: ${title ? title.textContent.trim() : ''}`;
      }
      index = next;
    };

    // Inicialização de estado (a primeira cena já vem ativa do servidor)
    slides.forEach((slide, i) => slide.toggleAttribute('inert', i !== 0));

    segments.forEach((seg, i) => seg.addEventListener('click', () => go(i, { announce: true })));
    const prev = $('[data-hero-prev]', hero);
    const next = $('[data-hero-next]', hero);
    if (prev) prev.addEventListener('click', () => go(index - 1, { announce: true }));
    if (next) next.addEventListener('click', () => go(index + 1, { announce: true }));

    if (toggle) {
      toggle.addEventListener('click', () => {
        userPaused = !userPaused;
        toggle.setAttribute('aria-pressed', String(userPaused));
        toggle.setAttribute('aria-label', userPaused ? 'Retomar rotação automática' : 'Pausar rotação automática');
        refreshPause();
      });
    }

    // O avanço automático acompanha o fim da barra de progresso (CSS é a fonte do tempo)
    hero.addEventListener('animationend', (event) => {
      if (autoplay && event.animationName === 'hero-progress') go(index + 1);
    });

    hero.addEventListener('pointerenter', () => { hovering = true; refreshPause(); });
    hero.addEventListener('pointerleave', () => { hovering = false; refreshPause(); });
    // Só o foco de teclado pausa; clicar com o mouse num botão não deve travar a rotação.
    hero.addEventListener('focusin', (event) => {
      if (!event.target.matches(':focus-visible')) return;
      focusing = true;
      refreshPause();
    });
    hero.addEventListener('focusout', (event) => {
      if (!hero.contains(event.relatedTarget)) { focusing = false; refreshPause(); }
    });
    document.addEventListener('visibilitychange', refreshPause);

    hero.addEventListener('keydown', (event) => {
      if (!event.target.closest('.hero__controls')) return;
      if (event.key === 'ArrowRight') { go(index + 1, { announce: true }); event.preventDefault(); }
      if (event.key === 'ArrowLeft') { go(index - 1, { announce: true }); event.preventDefault(); }
    });

    // Swipe horizontal no toque
    let startX = null;
    hero.addEventListener('pointerdown', (event) => { if (event.pointerType === 'touch') startX = event.clientX; });
    hero.addEventListener('pointerup', (event) => {
      if (startX === null) return;
      const delta = event.clientX - startX;
      startX = null;
      if (Math.abs(delta) > 56) go(index + (delta < 0 ? 1 : -1), { announce: true });
    });
  }

  /* ---------- Leitor de publicação (<dialog>) ---------- */
  function initReader() {
    const dialogs = $$('dialog.reader');
    if (!dialogs.length) return;

    const lock = () => {
      const gap = window.innerWidth - root.clientWidth;
      if (gap > 0) root.style.paddingRight = `${gap}px`;
      root.classList.add('has-dialog');
    };
    const unlock = () => {
      root.classList.remove('has-dialog');
      root.style.paddingRight = '';
    };

    const open = (dialog) => {
      if (typeof dialog.showModal !== 'function' || dialog.open) return;
      lock();
      dialog.showModal();
    };

    document.addEventListener('click', (event) => {
      const trigger = event.target.closest('[data-open-reader]');
      if (!trigger) return;
      const dialog = document.getElementById(trigger.dataset.openReader);
      if (!dialog) return;
      event.preventDefault();
      open(dialog);
    });

    dialogs.forEach((dialog) => {
      dialog.addEventListener('click', (event) => { if (event.target === dialog) dialog.close(); });
      dialog.addEventListener('close', () => {
        unlock();
        const owner = dialog.closest('article');
        if (owner && location.hash === `#${owner.id}`) {
          history.replaceState(null, '', location.pathname + location.search);
        }
      });
      $$('[data-close-reader]', dialog).forEach((btn) => btn.addEventListener('click', () => dialog.close()));
    });

    // Link direto: postagens#post-12 abre a publicação
    const openFromHash = () => {
      const id = decodeURIComponent(location.hash.slice(1));
      if (!id) return;
      const owner = document.getElementById(id);
      const dialog = owner && $('dialog.reader', owner);
      if (dialog) open(dialog);
    };
    openFromHash();
    window.addEventListener('hashchange', openFromHash);
  }

  /* ---------- Filtro de publicações (no navegador) ---------- */
  function initFilter() {
    const input = $('[data-filter]');
    if (!input) return;
    const list = $(input.dataset.filter);
    if (!list) return;

    const cards = $$('.post-card', list);
    const empty = $('[data-filter-empty]');
    const counter = $('[data-filter-count]');
    const normalize = (text) => text.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');
    const haystack = cards.map((card) => normalize(card.textContent));
    const label = (n) => `${n} ${n === 1 ? 'publicação' : 'publicações'}`;

    const apply = onFrame(() => {
      const query = normalize(input.value.trim());
      let visible = 0;
      cards.forEach((card, i) => {
        const match = !query || haystack[i].includes(query);
        card.hidden = !match;
        if (match) visible += 1;
      });
      if (empty) empty.hidden = visible !== 0;
      if (counter) counter.textContent = visible === cards.length ? label(cards.length) : `${visible} de ${label(cards.length)}`;
    });

    input.addEventListener('input', apply);
  }

  /* ---------- Campo de senha: mostrar/ocultar ---------- */
  function initPasswordToggle() {
    document.addEventListener('click', (event) => {
      const button = event.target.closest('[data-toggle-password]');
      if (!button) return;
      const input = document.getElementById(button.dataset.togglePassword);
      if (!input) return;
      const show = input.type === 'password';
      input.type = show ? 'text' : 'password';
      button.setAttribute('aria-pressed', String(show));
      button.setAttribute('aria-label', show ? 'Ocultar senha' : 'Mostrar senha');
    });
  }

  /* ---------- Upload de imagem com pré-visualização ---------- */
  function initDropzones() {
    const MAX_BYTES = 5 * 1024 * 1024; // mesmo limite do @MultipartConfig no servidor
    $$('[data-dropzone]').forEach((zone) => {
      const input = $('input[type="file"]', zone);
      const preview = $('.dropzone__preview', zone);
      const label = $('[data-dropzone-label]', zone);
      const error = $('[data-dropzone-error]', zone.parentElement);
      if (!input || !preview) return;

      let objectUrl = null;
      const initialLabel = label ? label.textContent : '';

      input.addEventListener('change', () => {
        if (error) error.hidden = true;
        const file = input.files && input.files[0];
        if (!file) return;

        if (file.size > MAX_BYTES) {
          input.value = '';
          if (error) { error.textContent = 'A imagem deve ter até 5 MB.'; error.hidden = false; }
          return;
        }

        if (objectUrl) URL.revokeObjectURL(objectUrl);
        objectUrl = URL.createObjectURL(file);
        preview.src = objectUrl;
        preview.hidden = false;
        zone.classList.add('has-preview');
        if (label) label.textContent = file.name;
      });

      ['dragenter', 'dragover'].forEach((type) => input.addEventListener(type, () => zone.classList.add('is-dragover')));
      ['dragleave', 'drop'].forEach((type) => input.addEventListener(type, () => zone.classList.remove('is-dragover')));

      // Evita sobrar o rótulo antigo quando a página volta pelo histórico
      window.addEventListener('pageshow', (event) => {
        if (event.persisted && label && !input.files.length) label.textContent = initialLabel;
      });
    });
  }

  /* ---------- Formulários: estado de carregamento e proteção contra duplo envio ---------- */
  function initFormLoading() {
    document.addEventListener('submit', (event) => {
      const form = event.target;
      if (!(form instanceof HTMLFormElement) || !form.matches('form[data-loading]')) return;
      if (form.dataset.submitting) { event.preventDefault(); return; }
      form.dataset.submitting = '1';
      form.setAttribute('aria-busy', 'true');
      const button = $('[type="submit"]', form);
      if (button) { button.classList.add('is-loading'); button.setAttribute('aria-disabled', 'true'); }
    });

    window.addEventListener('pageshow', (event) => {
      if (!event.persisted) return;
      $$('form[data-loading]').forEach((form) => {
        delete form.dataset.submitting;
        form.removeAttribute('aria-busy');
        const button = $('[type="submit"]', form);
        if (button) { button.classList.remove('is-loading'); button.removeAttribute('aria-disabled'); }
      });
    });
  }

  initHeader();
  initReveal();
  initPointerGlow();
  initImages();
  initHero();
  initReader();
  initFilter();
  initPasswordToggle();
  initDropzones();
  initFormLoading();
})();
