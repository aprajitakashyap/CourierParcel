document.addEventListener('DOMContentLoaded', () => {
    const loginView = document.getElementById('loginView');
    const signupView = document.getElementById('signupView');
    const toSignup = document.getElementById('toSignup');
    const toLogin = document.getElementById('toLogin');
    
    const loginForm = document.getElementById('loginForm');
    const signupForm = document.getElementById('signupForm');
    
    const notification = document.getElementById('notification');
    const notifMessage = document.getElementById('notifMessage');
    const notifIcon = document.getElementById('notifIcon');

    // Switch views
    toSignup.addEventListener('click', (e) => {
        e.preventDefault();
        loginView.classList.add('hidden');
        signupView.classList.remove('hidden');
    });

    toLogin.addEventListener('click', (e) => {
        e.preventDefault();
        signupView.classList.add('hidden');
        loginView.classList.remove('hidden');
    });

    // Handle Login
    loginForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        const email = document.getElementById('loginEmail').value;
        const password = document.getElementById('loginPassword').value;
        const btn = document.getElementById('loginBtn');
        
        setLoading(btn, true);

        try {
            const response = await fetch('/api/auth/login', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ email, password })
            });

            const data = await response.json();

            if (response.ok) {
                showNotification('Welcome back! Logging you in...', 'success');
                localStorage.setItem('token', data.token);
                localStorage.setItem('user', JSON.stringify(data));
                // In a real app, redirect here
                console.log('Login success:', data);
            } else {
                showNotification(data.message || 'Invalid credentials', 'error');
            }
        } catch (error) {
            showNotification('Server error. Please try again later.', 'error');
            console.error('Login error:', error);
        } finally {
            setLoading(btn, false);
        }
    });

    // Handle Signup
    signupForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        const name = document.getElementById('signupName').value;
        const email = document.getElementById('signupEmail').value;
        const password = document.getElementById('signupPassword').value;
        const phoneNumber = document.getElementById('signupPhone').value;
        const role = document.getElementById('signupRole').value;
        const btn = document.getElementById('signupBtn');

        setLoading(btn, true);

        try {
            const response = await fetch('/api/auth/register', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ name, email, password, phoneNumber, role })
            });

            const data = await response.json();

            if (response.ok) {
                showNotification('Account created successfully! Please sign in.', 'success');
                signupForm.reset();
                setTimeout(() => {
                    signupView.classList.add('hidden');
                    loginView.classList.remove('hidden');
                }, 2000);
            } else {
                showNotification(data.message || 'Registration failed', 'error');
            }
        } catch (error) {
            showNotification('Server error. Please try again later.', 'error');
            console.error('Signup error:', error);
        } finally {
            setLoading(btn, false);
        }
    });

    function showNotification(message, type) {
        notifMessage.textContent = message;
        notification.className = `notification ${type}`;
        notification.classList.remove('hidden');
        
        // Update icon based on type
        if (type === 'success') {
            notifIcon.setAttribute('data-lucide', 'check-circle');
        } else {
            notifIcon.setAttribute('data-lucide', 'alert-circle');
        }
        lucide.createIcons();

        setTimeout(() => {
            notification.classList.add('hidden');
        }, 5000);
    }

    function setLoading(btn, isLoading) {
        if (isLoading) {
            btn.disabled = true;
            btn.querySelector('span').textContent = 'Processing...';
        } else {
            btn.disabled = false;
            btn.querySelector('span').textContent = btn.id === 'loginBtn' ? 'Sign In' : 'Get Started';
        }
    }
});
