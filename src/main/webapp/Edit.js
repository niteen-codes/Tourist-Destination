function populateStates() {
    var country = document.getElementById("source").value;
    var stateDropdown = document.getElementById("state");
    stateDropdown.innerHTML = "<option value=''>Select State</option>";
    if (country === "USA") {
        var states = ["California", "Texas", "New York"];
        for (var i = 0; i < states.length; i++) {
            var option = document.createElement("option");
            option.text = states[i];
            option.value = states[i];
            stateDropdown.add(option);
        }
    } else if (country === "Canada") {
        var states = ["Ontario", "Quebec"];
        for (var i = 0; i < states.length; i++) {
            var option = document.createElement("option");
            option.text = states[i];
            option.value = states[i];
            stateDropdown.add(option);
        }
    } else if (country === "India") {
        var states = ["Maharashtra", "Uttar Pradesh"];
        for (var i = 0; i < states.length; i++) {
            var option = document.createElement("option");
            option.text = states[i];
            option.value = states[i];
            stateDropdown.add(option);
        }
    }
}

function populateCities() {
    var state = document.getElementById("state").value;
    var cityDropdown = document.getElementById("city");
    cityDropdown.innerHTML = "<option value=''>Select City</option>";
    if (state === "California") {
        var cities = ["Los Angeles", "San Francisco"];
        for (var i = 0; i < cities.length; i++) {
            var option = document.createElement("option");
            option.text = cities[i];
            option.value = cities[i];
            cityDropdown.add(option);
        }
    } else if (state === "Texas") {
        var cities = ["Houston", "Austin"];
        for (var i = 0; i < cities.length; i++) {
            var option = document.createElement("option");
            option.text = cities[i];
            option.value = cities[i];
            cityDropdown.add(option);
        }
    } else if (state === "New York") {
        var cities = ["New York City", "Buffalo"];
        for (var i = 0; i < cities.length; i++) {
            var option = document.createElement("option");
            option.text = cities[i];
            option.value = cities[i];
            cityDropdown.add(option);
        }
    } else if (state === "Ontario") {
        var cities = ["Toronto", "Ottawa"];
        for (var i = 0; i < cities.length; i++) {
            var option = document.createElement("option");
            option.text = cities[i];
            option.value = cities[i];
            cityDropdown.add(option);
        }
    } else if (state === "Quebec") {
        var cities = ["Montreal", "Quebec City"];
        for (var i = 0; i < cities.length; i++) {
            var option = document.createElement("option");
            option.text = cities[i];
            option.value = cities[i];
            cityDropdown.add(option);
        }
    } else if (state === "Maharashtra") {
        var cities = ["Mumbai", "Thane"];
        for (var i = 0; i < cities.length; i++) {
            var option = document.createElement("option");
            option.text = cities[i];
            option.value = cities[i];
            cityDropdown.add(option);
        }
    } else if (state === "Uttar Pradesh") {
        var cities = ["Ayodhya", "Prayagraj"];
        for (var i = 0; i < cities.length; i++) {
            var option = document.createElement("option");
            option.text = cities[i];
            option.value = cities[i];
            cityDropdown.add(option);
        }
    }
}
