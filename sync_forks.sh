#!/bin/bash

# Url to main repo. ! Replace with SSH (optional) !
UPSTREAM_URL="https://git.imp.fu-berlin.de/tobiak04/RA-Assembly-Exercises.git"

# Add upstream if not exists
if git remote | grep -q 'upstream'; then
    echo "Upstream already exists."
else
    echo "Adding upstream remote..."
    git remote add upstream $UPSTREAM_URL
fi

#verify remotes
git remote -v

#Fetch changes from upstream
echo "Fetching all changes from upstream..."
git fetch upstream

#track all branches from upstream and push them to origin
for branch in $(git branch -r | grep 'upstream/' | grep -v 'upstream/HEAD'); do
    #Extract the branch name
    local_branch=$(echo $branch | sed 's/upstream\///')

    #Check if branch already exists locally
    if git show-ref --verify --quiet refs/heads/$local_branch; then
        echo "Branch '$local_branch' already exists locally. Merging changes from upstream..."
        git checkout $local_branch
        git merge upstream/$local_branch
    else
        # checkout branch locally
        echo "Checking out and tracking new branch '$local_branch' from upstream..."
        git checkout -b $local_branch $branch
    fi

    #Push branch to origin (your fork)
    echo "Pushing branch '$local_branch' to origin..."
    git push origin $local_branch
done

echo "All branches have been fetched, tracked, and pushed to origin!"
