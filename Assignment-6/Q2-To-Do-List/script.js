// To-Do List Application

function addTask() {
    let taskText = document.getElementById("taskInput").value;

    if (taskText.trim() === "") {
        alert("Please enter a task.");
        return;
    }

    let li = document.createElement("li");

    let checkbox = document.createElement("input");
    checkbox.type = "checkbox";

    let taskName = document.createElement("span");
    taskName.innerHTML = taskText;
    taskName.className = "task-name";

    checkbox.onclick = function () {
        if (checkbox.checked) {
            taskName.className = "task-name completed";
        } else {
            taskName.className = "task-name";
        }

        updateCount();
    };

    let deleteButton = document.createElement("button");
    deleteButton.innerHTML = "Delete";
    deleteButton.className = "delete-button";

    deleteButton.onclick = function () {
        li.remove();
        updateCount();
    };

    li.appendChild(checkbox);
    li.appendChild(taskName);
    li.appendChild(deleteButton);

    document.getElementById("taskList").appendChild(li);

    document.getElementById("taskInput").value = "";

    updateCount();
}

function updateCount() {
    let tasks = document.querySelectorAll("#taskList li");
    let completedTasks = document.querySelectorAll("#taskList input:checked");

    document.getElementById("total").innerHTML = tasks.length;
    document.getElementById("completed").innerHTML = completedTasks.length;
}
