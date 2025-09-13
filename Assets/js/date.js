//Definir le date d'aujourd'hui

window.onload = function()
{
    const today = new Date();
    const yyyy = today.getFullYear();
    const mm = String(today.getMonth() + 1 ).padStart(2, '0');
    const dd = String(today.getDate()).padStart(2, '0');

    const Format = `${yyyy}-${mm}-${dd}`;
    document.getElementById('now').value = Format;
}