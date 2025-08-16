document.addEventListener('DOMContentLoaded', () => {
    const fetchButton = document.getElementById('fetchData');
    const resultDiv = document.getElementById('result');

    fetchButton.addEventListener('click', async () => {
        try {
            const response = await fetch('http://localhost:8080/api/data');
            const data = await response.text();
            resultDiv.innerHTML = `<p>${data}</p>`;
            console.log('Datos recibidos:', data);
        } catch (error) {
            resultDiv.innerHTML = '<p class="error">Error al conectar con el backend</p>';
            console.error('Error:', error);
        }
    });
});
