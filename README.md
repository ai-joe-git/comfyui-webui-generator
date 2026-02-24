# 🎨 ComfyUI WebUI Generator

Generate beautiful, standalone HTML interfaces for your ComfyUI workflows with just a few clicks!

[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://python.org)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![ComfyUI](https://img.shields.io/badge/ComfyUI-Compatible-purple.svg)](https://github.com/comfyanonymous/ComfyUI)

## ✨ Features

- 🎨 **Modern UI** - Beautiful, responsive interface with dark mode support
- 🖼️ **Visual Workflow Builder** - Drag-and-drop workflow management
- 🎬 **Multi-Modal Support** - Handle images, videos, and audio uploads
- 📱 **Responsive Design** - Works on desktop, tablet, and mobile
- 🚀 **One-Click Generate** - Instant HTML interface generation
- 🔄 **Real-time Preview** - See changes as you configure
- 💾 **Auto-Save** - Automatically saves your settings
- 🎯 **Presets System** - Save and load parameter presets
- ⌨️ **Keyboard Shortcuts** - Speed up your workflow
- 🖼️ **Enhanced Gallery** - View and manage generated outputs
- 📊 **Progress Tracking** - Real-time progress updates via WebSocket
- 🔧 **Bypass Controls** - Enable/disable node categories

## 🚀 Quick Start

### Prerequisites

- Python 3.8+
- ComfyUI running on your machine

### Installation

```bash
# Clone the repository
git clone https://github.com/ai-joe-git/comfyui-webui-generator.git
cd comfyui-webui-generator

# Install dependencies
pip install -r requirements.txt

# Run the application
python workflow_to_html_generator.py
```

The web interface will automatically open at `http://localhost:7860`

## 📖 How to Use

1. **Upload Workflow** - Load your ComfyUI workflow JSON file
2. **Configure Server** - Set your ComfyUI server URL (default: http://127.0.0.1:8188)
3. **Analyze** - The tool will fetch node definitions and analyze your workflow
4. **Select Parameters** - Choose which parameters to include in the interface
5. **Choose Features** - Enable features like Dark Mode, Presets, Gallery, etc.
6. **Generate** - Create your standalone HTML interface!

## 🎨 Supported Input Types

- 📝 **Text Inputs** - Textareas for prompts
- 🔢 **Numeric Values** - Sliders and number inputs
- 🎚️ **Range Sliders** - With real-time value display
- 🔄 **Dropdowns** - Model selectors, samplers, schedulers
- ✅ **Toggles** - Boolean switches
- 🎯 **Seed Fields** - With randomize button
- 🖼️ **Image Upload** - Drag-and-drop or file selection
- 🎬 **Video Upload** - Support for video inputs
- 🎵 **Audio Upload** - Support for audio files

## 🛠️ Technical Details

### Built With

- **Gradio** - Modern ML web interface framework
- **Bootstrap 5** - Responsive CSS framework
- **Font Awesome** - Beautiful icons
- **GLightbox** - Image viewer
- **Vanilla JavaScript** - No frameworks needed

### File Structure

```
comfyui-webui-generator/
├── workflow_to_html_generator.py    # Main application
├── requirements.txt               # Python dependencies
├── README.md                      # This file
├── LICENSE                        # MIT License
└── api_debug.json                 # ComfyUI API cache
```

### Generated Output

The generated HTML file is completely standalone and includes:
- All CSS embedded (no external dependencies except CDNs)
- All JavaScript embedded
- Automatic ComfyUI connection
- File upload capabilities
- Progress tracking
- Gallery management

## 🎭 Example Workflows

The tool supports any ComfyUI workflow including:
- Text-to-Image generation
- Image-to-Image transformations
- Video generation (LTX, AnimateDiff, etc.)
- Audio generation and processing
- Complex multi-node pipelines

## 🔧 Configuration

### ComfyUI Server

By default, the tool connects to `http://127.0.0.1:8188`. You can change this in the web interface.

### Features

Enable/disable features based on your needs:
- Dark Mode
- Preset System
- Enhanced Gallery
- Progress Tracking
- Tooltips
- Keyboard Shortcuts
- Auto-save Parameters
- Batch Generation

## ⌨️ Keyboard Shortcuts

- `Ctrl + Enter` - Generate
- `Ctrl + R` - Reset parameters
- `Ctrl + S` - Save preset
- `?` - Toggle shortcuts help

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [ComfyUI](https://github.com/comfyanonymous/ComfyUI) - The amazing node-based UI for Stable Diffusion
- [Gradio](https://gradio.app/) - For the wonderful web interface framework
- [Bootstrap](https://getbootstrap.com/) - For the beautiful UI components
- [Font Awesome](https://fontawesome.com/) - For the icons

## 📧 Contact

**AI Joe** - [@ai_joe_git](https://github.com/ai-joe-git)

Project Link: [https://github.com/ai-joe-git/comfyui-webui-generator](https://github.com/ai-joe-git/comfyui-webui-generator)

---

⭐ **Star this repo if you find it helpful!** ⭐
