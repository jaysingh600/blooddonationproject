
// ================= ALERT MESSAGE HELPERS =================
function showSuccess(message) {
    alert("✅ " + message);
}

function showError(message) {
    alert("❌ " + message);
}

// ================= PASSWORD VALIDATION =================
function validatePassword(password) {
    // Minimum 6 characters, 1 number
    const regex = /^(?=.*[0-9]).{6,}$/;

    return regex.test(password);
}

// Example usage for register form
function checkRegisterForm() {

    let password = document.getElementById("password").value;

    if (!validatePassword(password)) {
        showError("Password must be at least 6 characters and contain a number");
        return false;
    }

    return true;
}

// ================= SEARCH TABLE FILTER =================
function searchTable(inputId, tableId) {

    let input = document.getElementById(inputId);
    let filter = input.value.toLowerCase();
    let table = document.getElementById(tableId);
    let tr = table.getElementsByTagName("tr");

    for (let i = 1; i < tr.length; i++) {
        let rowText = tr[i].innerText.toLowerCase();

        if (rowText.includes(filter)) {
            tr[i].style.display = "";
        } else {
            tr[i].style.display = "none";
        }
    }
}

// ================= CONFIRM ACTION =================
function confirmAction(message) {
    return confirm("⚠️ " + message);
}

// ================= CLEAR FORM =================
function clearForm(formId) {
    document.getElementById(formId).reset();
}


