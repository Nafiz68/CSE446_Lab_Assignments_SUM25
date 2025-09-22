// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;


contract IssueTracker {
    enum Status { ACTIVE, IN_PROGRESS, COMPLETE, CLOSED }

    struct Issue {
        uint issueId;
        string description;
        Status status;
    }

    mapping(uint => Issue) public issueList;

    function addIssue(uint _issueId, string memory _description, Status _status) public {
        require(issueList[_issueId].issueId == 0, "Issue ID already exists");
        issueList[_issueId] = Issue(_issueId, _description, _status);
    }

    function updateIssueStatus(uint _issueId, Status _newStatus) public {
        Issue storage issue = issueList[_issueId];
        if (issue.issueId == 0) {
            revert("Issue does not exist");
        }

        if (issue.status == Status.ACTIVE) {
            require(_newStatus == Status.IN_PROGRESS, "Can only move from ACTIVE to IN_PROGRESS");
        } else if (issue.status == Status.IN_PROGRESS) {
            require(_newStatus == Status.COMPLETE, "Can only move from IN_PROGRESS to COMPLETE");
        } else if (issue.status == Status.COMPLETE) {
            require(_newStatus == Status.CLOSED, "Can only move from COMPLETE to CLOSED");
        } else {
            revert("No further transitions allowed");
        }

        issueList[_issueId].status = _newStatus;
    }
}



