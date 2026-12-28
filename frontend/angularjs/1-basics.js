var app = angular.module("basicsApp", []);

// Task 2: controller
app.controller("CourseController", function ($scope) {
  $scope.course = "AngularJS";
});

// Task 2: directive, used in the page as <welcome-message>
app.directive("welcomeMessage", function () {
  return {
    restrict: "E",
    scope: { name: "@" },
    template: "<p class='output'>Welcome, {{ name }}. This text comes from a directive.</p>"
  };
});

// Task 4: $rootScope is available to the whole application
app.run(function ($rootScope) {
  $rootScope.country = "India";
});

// Task 4: $scope is available only inside its own controller
app.controller("FirstController", function ($scope) {
  $scope.city = "Hyderabad";
});
app.controller("SecondController", function ($scope) {
  // city is not set here
});
