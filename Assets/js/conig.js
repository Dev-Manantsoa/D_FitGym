document.getElementById("date1").addEventListener("input", updateDate);
document.getElementById("increment").addEventListener("change", updateDate);

function updateDate() {
    const date1 = document.getElementById("date1").value;
    const increment = parseInt(document.getElementById("increment").value);

    if (date1) {
        // Convertir la date1 en un objet Date
        const dateObj = new Date(date1);

        // Ajouter les jours en fonction de la sélection
        if (increment === 1) {
            // Ajouter 30 jours
            dateObj.setDate(dateObj.getDate() + 30);
            // Mettre à jour le montant à payer
            document.getElementById("montant").value = "60 000 Ar";
        } else{
            // Ajouter 365 jours (1 an)
            dateObj.setDate(dateObj.getDate() + 365);
            // Mettre à jour le montant à payer
            document.getElementById("montant").value = "720 000 Ar";
        }

        // Mettre à jour le deuxième champ de date avec la nouvelle date
        const date2 = dateObj.toISOString().split('T')[0]; // Format YYYY-MM-DD
        document.getElementById("date2").value = date2;
    }
}


