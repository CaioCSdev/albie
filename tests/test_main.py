import pytest
from unittest.mock import patch, MagicMock
from textual.widgets import Footer, Header
from textual.app import App

from main import StopwatchApp


class TestStopwatchApp:
    """Test suite for StopwatchApp class."""

    def test_app_initialization(self):
        """Test that StopwatchApp initializes correctly."""
        app = StopwatchApp()
        assert isinstance(app, App)
        assert isinstance(app, StopwatchApp)

    def test_app_title_and_bindings(self):
        """Test that the app has correct bindings defined."""
        app = StopwatchApp()

        # Check that bindings are defined
        assert hasattr(app, 'BINDINGS')
        assert len(app.BINDINGS) == 1

        # Check the dark mode toggle binding
        binding = app.BINDINGS[0]
        assert binding[0] == "d"  # key
        assert binding[1] == "toggle_dark"  # action
        assert binding[2] == "Toggle dark mode"  # description

    def test_compose_method(self):
        """Test that compose method yields correct widgets."""
        app = StopwatchApp()

        # Get the widgets from compose
        widgets = list(app.compose())

        # Should have exactly 2 widgets
        assert len(widgets) == 2

        # First widget should be Header
        assert isinstance(widgets[0], Header)

        # Second widget should be Footer
        assert isinstance(widgets[1], Footer)

    def test_action_toggle_dark_from_light(self):
        """Test toggle_dark action when starting from light theme."""
        app = StopwatchApp()

        # Set initial theme to light
        app.theme = "textual-light"

        # Call the toggle action
        app.action_toggle_dark()

        # Should now be dark theme
        assert app.theme == "textual-dark"

    def test_action_toggle_dark_from_dark(self):
        """Test toggle_dark action when starting from dark theme."""
        app = StopwatchApp()

        # Set initial theme to dark
        app.theme = "textual-dark"

        # Call the toggle action
        app.action_toggle_dark()

        # Should now be light theme
        assert app.theme == "textual-light"

    def test_action_toggle_dark_from_other_theme(self):
        """Test toggle_dark action when starting from a different theme."""
        app = StopwatchApp()

        # Set initial theme to something that's not light or dark
        # We'll use None to simulate an uninitialized state
        original_theme = app.theme
        app._theme = "some-other-theme"  # Direct assignment to bypass validation

        # Call the toggle action
        app.action_toggle_dark()

        # Should now be light theme (default case)
        assert app.theme == "textual-light"

    def test_multiple_theme_toggles(self):
        """Test multiple consecutive theme toggles."""
        app = StopwatchApp()

        # Start with light theme
        app.theme = "textual-light"

        # Toggle to dark
        app.action_toggle_dark()
        assert app.theme == "textual-dark"

        # Toggle back to light
        app.action_toggle_dark()
        assert app.theme == "textual-light"

        # Toggle to dark again
        app.action_toggle_dark()
        assert app.theme == "textual-dark"

    def test_app_docstring(self):
        """Test that the app has a proper docstring."""
        assert StopwatchApp.__doc__ == "A Textual app to manage stopwatches."

    def test_main_execution(self):
        """Test that the main block would create and run the app."""
        # Test that we can create an app instance and it has a run method
        app = StopwatchApp()

        # Verify the app has the run method (inherited from App)
        assert hasattr(app, 'run')
        assert callable(getattr(app, 'run'))

    def test_app_inheritance(self):
        """Test that StopwatchApp properly inherits from App."""
        app = StopwatchApp()

        # Should have App methods
        assert hasattr(app, 'run')
        assert hasattr(app, 'compose')
        assert hasattr(app, 'theme')

        # Should be instance of both
        assert isinstance(app, App)
        assert isinstance(app, StopwatchApp)

    def test_compose_return_type(self):
        """Test that compose method returns a generator."""
        app = StopwatchApp()

        # compose should return a generator/iterator
        compose_result = app.compose()

        # Should be able to iterate over it
        widgets = []
        for widget in compose_result:
            widgets.append(widget)

        assert len(widgets) == 2
        assert all(hasattr(widget, 'id') for widget in widgets)  # Basic widget check


class TestStopwatchAppIntegration:
    """Integration tests for StopwatchApp."""

    def test_app_can_be_instantiated_multiple_times(self):
        """Test that multiple instances can be created without conflicts."""
        app1 = StopwatchApp()
        app2 = StopwatchApp()

        # Both should be separate instances
        assert app1 is not app2

        # Both should have same bindings
        assert app1.BINDINGS == app2.BINDINGS

        # Theme changes to one shouldn't affect the other
        app1.theme = "textual-dark"
        app2.theme = "textual-light"

        app1.action_toggle_dark()
        app2.action_toggle_dark()

        assert app1.theme == "textual-light"
        assert app2.theme == "textual-dark"
