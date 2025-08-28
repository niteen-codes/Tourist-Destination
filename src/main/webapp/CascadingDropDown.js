(function() {
  'use strict';
  
  const sourceData = {
    "USA": {
      "California": ["Los Angeles", "San Francisco"],
      "Texas": ["Houston", "Austin"],
      "New York": ["New York City", "Buffalo"]
    },
    "Canada": {
      "Ontario": ["Toronto", "Ottawa"],
      "Quebec": ["Montreal", "Quebec City"]
    },
    
    "India": {
      "Maharashtra": ["Mumbai", "Thane"],
      "Uttar Pradesh": ["Ayodhya", "Prayagraj"]
    }
  };

  function populateCountries() {
    const countryDropdown = document.getElementById("country");
    if (!countryDropdown) {
      console.warn('Source country dropdown not found');
      return;
    }
    
    countryDropdown.innerHTML = "<option value=''>Select Country</option>";
    for (const country in sourceData) {
      const option = document.createElement("option");
      option.text = country;
      option.value = country;
      countryDropdown.add(option);
    }
  }

  function populateStates() {
    const country = document.getElementById("country").value;
    const stateDropdown = document.getElementById("state");
    
    if (!stateDropdown) {
      console.warn('Source state dropdown not found');
      return;
    }
    
    stateDropdown.innerHTML = "<option value=''>Select State</option>";
    if (country !== "" && sourceData[country]) {
      for (const state in sourceData[country]) {
        const option = document.createElement("option");
        option.text = state;
        option.value = state;
        stateDropdown.add(option);
      }
      stateDropdown.style.display = "block"; 
    } else {
      stateDropdown.style.display = "none"; 
    }
  }

  function populateCities() {
    const country = document.getElementById("country").value;
    const state = document.getElementById("state").value;
    const cityDropdown = document.getElementById("city");
    
    if (!cityDropdown) {
      console.warn('Source city dropdown not found');
      return;
    }
    
    cityDropdown.innerHTML = "<option value=''>Select City</option>";
    if (state !== "" && sourceData[country] && sourceData[country][state]) {
      for (const city of sourceData[country][state]) {
        const option = document.createElement("option");
        option.text = city;
        option.value = city;
        cityDropdown.add(option);
      }
      cityDropdown.style.display = "block"; 
    } else {
      cityDropdown.style.display = "none"; 
    }
  }
  
  // Expose functions globally
  window.populateCountries = populateCountries;
  window.populateStates = populateStates;
  window.populateCities = populateCities;

  // Initialize when DOM is loaded
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', populateCountries);
  } else {
    populateCountries();
  }
  
})();