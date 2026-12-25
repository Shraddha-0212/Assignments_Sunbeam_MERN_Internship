

let count = 0;

function showCount() {
    document.getElementById("count").innerHTML = count;

    if (count > 0) {
        document.getElementById("count").style.color = "green";
    } else if (count < 0) {
        document.getElementById("count").style.color = "red";
    } else {
        document.getElementById("count").style.color = "black";
    }
}


function increment() {
    count++;
    showCount();
}

function decrement() {
    count--;
    showCount();
}

function reset() {
    count = 0;
    showCount();
}
