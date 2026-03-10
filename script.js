document.addEventListener('DOMContentLoaded', () => {
    // mobile navigation toggle
    const mobileToggle = document.querySelector('.mobile-toggle');
    const mainNav = document.querySelector('.main-nav');

    if (mobileToggle && mainNav) {
        mobileToggle.addEventListener('click', () => {
            mainNav.classList.toggle('active');
            // toggle icon between hamburger and close
            if (mainNav.classList.contains('active')) {
                mobileToggle.textContent = '✕';
            } else {
                mobileToggle.textContent = '☰';
            }
        });
    }

    // close mobile menu when clicking outside
    document.addEventListener('click', (e) => {
        if (mainNav && mainNav.classList.contains('active') && !e.target.closest('.nav-container')) {
            mainNav.classList.remove('active');
            mobileToggle.textContent = '☰';
        }
    });

    // form submissions (mocking success for static site)
    const admissionForm = document.getElementById('admission-form');
    if (admissionForm) {
        admissionForm.addEventListener('submit', (e) => {
            e.preventDefault();

            // basic validation check
            const name = document.getElementById('studentname').value;
            const phone = document.getElementById('phone').value;

            if (name && phone) {
                // in a real app, this would send data to a server
                // here we just show a success message

                // create overlay
                const overlay = document.createElement('div');
                overlay.style.cssText = `
                    position: fixed;
                    top: 0;
                    left: 0;
                    width: 100%;
                    height: 100%;
                    background: rgba(0,0,0,0.7);
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    z-index: 1000;
                `;

                const popup = document.createElement('div');
                popup.style.cssText = `
                    background: white;
                    padding: 2.5rem;
                    border-radius: 0.5rem;
                    text-align: center;
                    max-width: 400px;
                    width: 90%;
                    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
                    border-top: 5px solid #064e3b;
                `;

                popup.innerHTML = `
                    <div style="width: 60px; height: 60px; background: #064e3b; color: white; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 2rem; margin: 0 auto 1.5rem;">✓</div>
                    <h3 style="color: #064e3b; font-size: 1.5rem; margin-bottom: 1rem;">جزاک اللہ!</h3>
                    <p style="margin-bottom: 1.5rem; font-size: 1.1rem; line-height: 1.6;">آپ کی درخواست کامیابی کے ساتھ موصول ہو گئی ہے۔ ہم جلد ہی آپ سے رابطہ کریں گے۔</p>
                    <button id="closepopup" class="btn" style="width: 100%;">ٹھیک ہے</button>
                `;

                overlay.appendChild(popup);
                document.body.appendChild(overlay);

                document.getElementById('closepopup').addEventListener('click', () => {
                    document.body.removeChild(overlay);
                    admissionForm.reset();
                });
            }
        });
    }

    const contactForm = document.getElementById('contact-form');
    if (contactForm) {
        contactForm.addEventListener('submit', (e) => {
            e.preventDefault();

            const name = document.getElementById('contactname').value;
            const message = document.getElementById('contactmessage').value;

            if (name && message) {
                const btn = contactForm.querySelector('button[type="submit"]');
                const originalText = btn.textContent;

                btn.textContent = 'بھیجا جا رہا ہے...';
                btn.style.opacity = '0.7';

                // simulate network request
                setTimeout(() => {
                    btn.textContent = 'پیغام بھیج دیا گیا!';
                    btn.style.backgroundColor = '#065f46';
                    btn.style.color = '#d4af37';
                    btn.style.opacity = '1';

                    contactForm.reset();

                    setTimeout(() => {
                        btn.textContent = originalText;
                        btn.style.backgroundColor = '';
                        btn.style.color = '';
                    }, 3000);
                }, 1000);
            }
        });
    }

    // smooth scrolling for anchor links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            const targetId = this.getAttribute('href');
            if (targetId === '#') return;

            const targetElement = document.querySelector(targetId);
            if (targetElement) {
                e.preventDefault();
                targetElement.scrollIntoView({
                    behavior: 'smooth'
                });
            }
        });
    });
});

