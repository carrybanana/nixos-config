{
  pkgs,
  ...
}:

{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    opts = {
      number = true; # 显示绝对行号
      relativenumber = true; # 同时显示相对行号（方便跳转）
      tabstop = 4; # 一个 <Tab> 字符在屏幕上显示的宽度为 4 个空格
      shiftwidth = 4; # 使用 >> 或 << 进行自动缩进时，移动的宽度为 4 个空格
      expandtab = true; # 关键：将输入的 <Tab> 自动转换为空格
    };

    globals = {
      mapleader = " ";          # 空格键作为 Leader
      loaded_netrw = 1;         # 新增：禁用 netrw
      loaded_netrwPlugin = 1;   # 新增：禁用 netrw 插件
    };

    # LSP：clangd 负责 C++ 智能；CMake 插件：构建、运行、调试的核心
    plugins = {
      # ===== 新增：ToggleTerm 终端插件 =====
      toggleterm = {
        enable = true;
        settings = {
          # 终端打开方向：horizontal（横向分割）/ vertical / float / tab
          direction = "horizontal";
          # 横向分割时终端高度（行数）
          size = 15;
        };
      };

      lsp = {
        enable = true;
        servers.clangd = {
          enable = true;
          package = pkgs.llvmPackages_23.clang-tools;
          #           extraOptions = {
          #             fallbackFlags = [ "-std=c++26" ];
          #           };
        };
      };

      # 用 blink-cmp
      blink-cmp = {
        enable = true;
        settings = {
          # 1. 补全来源：lsp (clangd) 和 buffer 是核心
          sources.default = [
            "lsp"
            "path"
            "buffer"
          ];

          # 2. 使用内置的 "default" 预设键位（推荐新手先用这个）
          keymap.preset = "default";

          # 3. (可选) 自定义部分快捷键，覆盖预设
          # keymap = {
          #   "<C-Space>" = [ "show" "fallback" ];   # 手动触发补全
          #   "<CR>" = [ "accept" "fallback" ];      # 回车确认
          #   "<C-j>" = [ "select_next" "fallback" ]; # 向下选择
          #   "<C-k>" = [ "select_prev" "fallback" ]; # 向上选择
          # };
        };
      };

      # C++ 调试还需要 lldb 适配器，否则 CMakeDebug 仍不可用
      dap.enable = true;
      dap-lldb.enable = true;

      cmake-tools = {
        enable = true;
        settings = {
          cmake_build_directory = "build";

          # 让 CMake 自动生成 compile_commands.json，clangd 需要它；并用 Ninja 作为生成器
          cmake_generate_options = {
            "-DCMAKE_EXPORT_COMPILE_COMMANDS=1" = true;
            "-G" = "Ninja";
          };

          # 让 CMakeDebug 使用 lldb 适配器
          cmake_dap_configuration = {
            name = "cpp";
            type = "lldb";
            request = "launch";
          };

          # ===== 构建阶段：使用 ToggleTerm =====
          cmake_executor = {
            name = "toggleterm";
          };

          # ===== 运行阶段：使用 ToggleTerm（这才是解决输入问题的关键！）=====
          cmake_runner = {
            name = "toggleterm";
          };
        };
      };

      # neo-tree 侧边栏文件树插件
      neo-tree = {
        enable = true;
        # 必须加上这一行，否则 settings 不会生效
        callSetup = true; 
        settings = {
          window = {
            width = 30;
            position = "left";
          };
          # 启动 Neovim 时自动打开文件树（排除特定文件类型，避免启动时弹窗）
          auto_open = {
            enabled = true;
            ignore_filetypes = [ "dashboard" "startify" "markdown" ];
          };
        };
      };
    };

    # 快捷键
    keymaps = [
      {
        key = "<leader>cb";
        mode = "n";
        action = "<cmd>CMakeBuild<CR>";
        options.desc = "CMake: 编译项目";
      }

      {
        key = "<leader>cr";
        mode = "n";
        action = "<cmd>CMakeRun<CR>";
        options.desc = "CMake: 编译并运行";
      }

      {
        key = "<leader>cd";
        mode = "n";
        action = "<cmd>CMakeDebug<CR>";
        options.desc = "CMake: 调试";
      }

      {
        key = "<leader>ct";
        mode = "n";
        action = "<cmd>CMakeSelectLaunchTarget<CR>";
        options.desc = "CMake: 选择运行/调试目标";
      }

      # ===== 新增：手动开关 ToggleTerm 终端 =====
      {
        key = "<leader>tt";
        mode = "n";
        action = "<cmd>ToggleTerm<CR>";
        options.desc = "Toggle Terminal";
      }

      # 手动开关侧边栏文件树
      {
        key = "<leader>e";
        mode = "n";
        action = "<cmd>Neotree toggle<CR>";
        options.desc = "切换文件树 (Explorer)";
      }
    ];
  };
}
