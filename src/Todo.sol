// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Todo {
    struct Task {
        string title;
        bool isComplete;
        uint256 id;
        uint256 timestamp;
    }

    Task[] public tasks;
    uint256 todo_id;

    event TaskCreated(uint256 indexed todo_id, string indexed title, uint256 indexed timestamp);

    function createTask(string memory _title) public {
        todo_id = todo_id + 1;
        Task memory task = Task({id: todo_id, title: _title, isComplete: false, timestamp: block.timestamp});
        tasks.push(task);

        emit TaskCreated(todo_id, _title, block.timestamp);
    }

    function allTasks() public view returns (Task[] memory) {
        return tasks;
    }

    function updateTasks(bool isComplete, uint256 _todo_id, string calldata _title) external {
        for (uint256 i = 0; i < tasks.length; i++) {
            if (tasks[i].id == _todo_id) {
                tasks[i].title = _title;
                tasks[i].isComplete = isComplete;
                break;
            }
        }
    }

    function deleteTask(uint256 id) public {
        for (uint256 i = 0; i < tasks.length; i++) {
            if (tasks[i].id == id) {
                Task memory temp = tasks[i];
                tasks[i] = tasks[tasks.length - 1];
                tasks[tasks.length - 1] = temp;
                tasks.pop();
            }
        }
    }
}
