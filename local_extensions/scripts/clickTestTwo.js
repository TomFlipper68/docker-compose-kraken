clickTestTwo = new ClickHandler({});
clickTestTwo.beforeClickSelect = function(data) {
    console.log("before", data);
    return true;
};
clickTestTwo.afterClickSelect = function(data) {
    console.log("after", data);
    return true;
};
