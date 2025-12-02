document.getElementById('load-sw').addEventListener('click', async () => {
    if ('serviceWorker' in navigator) {
        try {
            const registration = await navigator.serviceWorker.register('sw.js');
            console.log('Service worker startde with scope:', registration.scope);
        }   catch(error) {
            console.error('Service Worker nots taerd:', error)
        }
    }
});