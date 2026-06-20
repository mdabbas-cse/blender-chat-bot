"""
AI Chatbot using Facebook BlenderBot and Gradio
A simple, friendly chatbot that maintains conversation history
"""

import gradio as gr
from transformers import pipeline
import logging
from typing import List, Tuple

# Configure logging for better error tracking
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

# Global variables to store the model
chatbot_pipeline = None
MAX_HISTORY = 10  # Keep last 10 exchanges to maintain context


def initialize_model():
    """
    Initialize the BlenderBot model on first use.
    This function is called once to load the model from Hugging Face.
    """
    global chatbot_pipeline
    try:
        logger.info("Loading Facebook BlenderBot model...")
        chatbot_pipeline = pipeline(
            "conversational",
            model="facebook/blenderbot-400M-distill",
            device=-1  # Use CPU; set to 0 for GPU
        )
        logger.info("Model loaded successfully!")
        return True
    except Exception as e:
        logger.error(f"Error loading model: {str(e)}")
        return False


def chat(user_input: str, history: List[Tuple[str, str]]) -> Tuple[str, List[Tuple[str, str]]]:
    """
    Process user input and generate a chatbot response.

    Args:
        user_input: The message from the user
        history: List of previous conversation turns

    Returns:
        Tuple containing the bot's response and updated history
    """

    # Validate input
    if not user_input or not user_input.strip():
        return "", history

    user_input = user_input.strip()

    try:
        # Initialize model if not already done
        if chatbot_pipeline is None:
            if not initialize_model():
                return "❌ Error: Failed to load the chatbot model. Please try again later.", history

        # Build conversation for the model
        from transformers import Conversation  # noqa: PLC0415

        # Reconstruct conversation history for context
        conversation = Conversation()

        # Add previous exchanges to maintain context
        for past_user_msg, past_bot_msg in history[-MAX_HISTORY:]:
            conversation.messages.append({"role": "user", "content": past_user_msg})
            conversation.messages.append({"role": "assistant", "content": past_bot_msg})

        # Add the current user input
        conversation.messages.append({"role": "user", "content": user_input})

        # Generate response from the model
        logger.info(f"Processing user input: {user_input}")
        response = chatbot_pipeline(conversation)

        # Extract the bot's response (last message from assistant)
        bot_response = response.messages[-1]["content"]

        logger.info(f"Bot response: {bot_response}")

        # Update history
        new_history = history + [(user_input, bot_response)]

        return bot_response, new_history

    except Exception as e:
        logger.error(f"Error generating response: {str(e)}")
        error_message = f"❌ Sorry, something went wrong: {str(e)}"
        return error_message, history


def create_interface():
    """
    Create a simple, robust Gradio interface for the chatbot.
    Uses ChatInterface which is optimized for chat applications.
    """

    def process_chat(message, chat_history):
        """Process chat message and return updated history."""
        if not message or not message.strip():
            return ""

        bot_response, _ = chat(message, chat_history)
        return bot_response

    # Create ChatInterface - simpler and more reliable than Blocks
    interface = gr.ChatInterface(
        fn=process_chat,
        title="🤖 AI Chatbot",
        description="Chat with an AI powered by Facebook BlenderBot (400M parameters). The chatbot remembers your conversation!",
        examples=[
            ["Hi there! How are you doing?"],
            ["Tell me an interesting fact"],
            ["What's your favorite way to spend time?"],
            ["Recommend a good book or movie"],
        ],
        theme="soft",
        retry_btn=None,
        undo_btn="↩️ Undo",
        clear_btn="🗑️ Clear",
    )

    return interface


def main():
    """Main entry point for the application."""
    logger.info("Starting AI Chatbot Application...")

    try:
        # Create the Gradio interface
        interface = create_interface()

        # Launch the web app
        logger.info("Launching Gradio interface...")
        interface.launch(
            server_name="0.0.0.0",
            server_port=7860,
            share=False,
            show_error=True,
            max_threads=10,
            quiet=False
        )

    except Exception as e:
        logger.error(f"Failed to start application: {str(e)}")
        raise


if __name__ == "__main__":
    main()
