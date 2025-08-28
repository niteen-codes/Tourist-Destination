(function() {
    'use strict';
    
    const destStates = {
        "Australia": ["New South Wales", "Victoria", "Queensland"],
        "United Kingdom": ["England", "Scotland", "Wales", "Northern Ireland"],
        "Indonesia": ["Bali", "Jakarta", "Yogyakarta"],
        "China": ["Beijing", "Shanghai", "Guangzhou"],
        "India": ["Maharashtra", "Uttar Pradesh", "Tamil Nadu"]
    };

    const destCities = {
        "New South Wales": ["Sydney"],
        "Victoria": ["Melbourne"],
        "Queensland": ["Brisbane"],
        "England": ["London"],
        "Scotland": ["Edinburgh"],
        "Wales": ["Cardiff"],
        "Northern Ireland": ["Belfast"],
        "Bali": ["Denpasar"],
        "Jakarta": ["Jakarta"],
        "Yogyakarta": ["Yogyakarta"],
        "Beijing": ["Beijing"],
        "Shanghai": ["Shanghai"],
        "Guangzhou": ["Guangzhou"],
        "Maharashtra": ["Mumbai", "Pune"],
        "Uttar Pradesh": ["Lucknow", "Agra"],
        "Tamil Nadu": ["Chennai", "Coimbatore"]
    };

    function populateDestStates() {
        try {
            const countryElement = document.getElementById("country1");
            const stateDropdown = document.getElementById("state1");
            const cityDropdown = document.getElementById("city1");
            
            if (!countryElement || !stateDropdown || !cityDropdown) {
                console.warn('Destination dropdowns not found:', {
                    country: !!countryElement,
                    state: !!stateDropdown, 
                    city: !!cityDropdown
                });
                return;
            }
            
            const country = countryElement.value;
            console.log('Populating destination states for country:', country);
            
            stateDropdown.innerHTML = '<option value="" disabled selected>-select-</option>';
            cityDropdown.innerHTML = '<option value="" disabled selected>-select-</option>';
            
            if (country !== "" && destStates[country]) {
                for (const state of destStates[country]) {
                    const option = document.createElement("option");
                    option.value = state;
                    option.textContent = state;
                    stateDropdown.appendChild(option);
                }
                stateDropdown.style.display = "block";
                console.log('Added', destStates[country].length, 'states for', country);
            } else {
                stateDropdown.style.display = "none";
                cityDropdown.style.display = "none";
                console.log('No states found for country:', country);
            }
        } catch (error) {
            console.error('Error in populateDestStates:', error);
        }
    }

    function populateDestCities() {
        try {
            const stateElement = document.getElementById("state1");
            const cityDropdown = document.getElementById("city1");
            
            if (!stateElement || !cityDropdown) {
                console.warn('Destination city elements not found:', {
                    state: !!stateElement,
                    city: !!cityDropdown
                });
                return;
            }
            
            const state = stateElement.value;
            console.log('Populating destination cities for state:', state);
            
            cityDropdown.innerHTML = '<option value="" disabled selected>-select-</option>';
            
            if (state !== "" && destCities[state]) {
                for (const city of destCities[state]) {
                    const option = document.createElement("option");
                    option.value = city;
                    option.textContent = city;
                    cityDropdown.appendChild(option);
                }
                cityDropdown.style.display = "block";
                console.log('Added', destCities[state].length, 'cities for', state);
            } else {
                cityDropdown.style.display = "none";
                console.log('No cities found for state:', state);
            }
        } catch (error) {
            console.error('Error in populateDestCities:', error);
        }
    }
    
    // Make functions globally accessible
    window.populateDestStates = populateDestStates;
    window.populateDestCities = populateDestCities;
    
})();