"""A Simple To-Do List"""

walker ToDoList {
    has tasks: list;

    can start with `root entry;
    can add_task with add entry;
    can show_tasks with view entry;
}

node add {
    has new_task: str;
}

node view { }

# Will run when in CLI mode (not in cloud)
with entry:__main__ {
    root spawn ToDoList(["Finish assignment", "Go for workout"]);
    root spawn ToDoList(["Prepare hackathon pitch"]);
}
