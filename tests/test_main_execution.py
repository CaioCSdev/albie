import pytest
from main import StopwatchApp


class TestMainExecution:
    """Integration tests for main execution."""

    def test_script_can_be_imported(self):
        """Test that the script can be imported without errors."""
        try:
            import main
            # If we get here, the import succeeded
            assert hasattr(main, 'StopwatchApp')
            assert hasattr(main.StopwatchApp, 'run')
        except Exception as e:
            pytest.fail(f"Failed to import main module: {e}")

    def test_main_creates_runnable_app(self):
        """Test that the main module creates a functional app instance."""
        # Test that we can create an app like the main block would
        app = StopwatchApp()

        # Verify it has the run method and other expected attributes
        assert hasattr(app, 'run')
        assert callable(getattr(app, 'run'))
        assert hasattr(app, 'compose')
        assert hasattr(app, 'action_toggle_dark')

    def test_app_ready_for_execution(self):
        """Test that the app is ready to be executed like in the main block."""
        # Create app instance as done in main
        app = StopwatchApp()

        # Verify all necessary components are present
        assert app.BINDINGS is not None
        assert len(app.BINDINGS) > 0
        assert hasattr(app, 'theme')

        # Verify compose method works
        widgets = list(app.compose())
        assert len(widgets) == 2
