// 1) Blocos aparecem suavemente ao rolar a página
(function () {
    var itens = document.querySelectorAll('.aparecer');
    if (!('IntersectionObserver' in window)) {
        itens.forEach(function (i) { i.classList.add('visivel'); });
        return;
    }
    var obs = new IntersectionObserver(function (lista) {
        lista.forEach(function (e) {
            if (e.isIntersecting) { e.target.classList.add('visivel'); obs.unobserve(e.target); }
        });
    }, { threshold: 0.12 });
    itens.forEach(function (i) { obs.observe(i); });
})();

// 2) Contadores animados (números "em números" e total do relatório)
(function () {
    document.querySelectorAll('.contador').forEach(function (el) {
        var alvo = parseInt(el.getAttribute('data-alvo'), 10);
        if (isNaN(alvo) || alvo <= 0) return;
        var semPonto = el.getAttribute('data-sem-ponto') === '1';
        var atual = 0, passo = Math.max(1, Math.round(alvo / 70));
        var t = setInterval(function () {
            atual += passo;
            if (atual >= alvo) { atual = alvo; clearInterval(t); }
            el.textContent = semPonto ? String(atual) : atual.toLocaleString('pt-BR');
        }, 25);
    });
})();

// 3) Efeito de movimento no fundo do banner ao rolar (parallax leve)
(function () {
    var hero = document.querySelector('.hero');
    if (!hero) return;
    window.addEventListener('scroll', function () {
        hero.style.backgroundPosition = 'center, center ' + (window.scrollY * 0.3) + 'px, center';
    });
})();
