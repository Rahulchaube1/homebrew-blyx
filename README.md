# Homebrew tap for Blyx

<!-- blyx-repository-traffic -->
[![GitHub views, clones, stars and forks for homebrew-blyx](https://raw.githubusercontent.com/Rahulchaube1/blyxxxx/refs/heads/codex/github-traffic/cards/homebrew-blyx.svg)](https://github.com/Rahulchaube1/blyxxxx/blob/codex/github-traffic/README.md#homebrew-blyx)

## Build with Blyx Direct on Linux x86-64

The self-hosted compiler builds native executables from Blyx source. The formula installs the `blyxc-direct` command and a copy of the compiler's own Blyx source.

```sh
brew install rahulchaube1/blyx/blyx-direct
printf 'fn main() { println!(6 * 7); }\n' > answer.blyx
blyxc-direct build answer.blyx -o answer
./answer
```

The program prints `42`. The `share/blyx-direct` directory under `brew --prefix blyx-direct` contains `compiler.blyx` and runnable examples. Run `brew test rahulchaube1/blyx/blyx-direct` to rebuild the compiler and check the result. [Blyx Direct downloads](https://www.blyx-lang.space/download#direct)

## Install the interpreter and numerical tools

Install the Blyx command-line compiler on Apple Silicon macOS or x86-64 Linux.

```sh
brew install rahulchaube1/blyx/blyx
blyxc --version
brew test rahulchaube1/blyx/blyx
```

The formula checks the SHA-256 digest of the official release. Use `blyxc run main.blyx` to execute your program on the bytecode VM. On Linux x86-64, `blyxc build --backend selfhost main.blyx -o example` builds a native executable with the bundled compiler written in Blyx. Its source is installed under `share/blyx/compiler.blyx`. Linux also supports the hosted direct ELF backend for scalar and vector programs. The wider native backend on both platforms requires Rust and a host linker. [Blyx 0.5.0 release](https://github.com/Rahulchaube1/blyxxxx/releases/tag/v0.5.0)

## Evaluate a model

ModelGate compares two sets of predictions for the same labelled observations. It reads a CSV with columns `label,baseline,candidate`, writes a JSON report and exits with status 1 if the candidate regresses.

```sh
brew install rahulchaube1/blyx/modelgate
modelgate predictions.csv --fn-cost 5
brew test rahulchaube1/blyx/modelgate
```

[ModelGate input and examples](https://github.com/Rahulchaube1/blyx-modelgate) · [Language guide](https://doc.blyx-lang.space/) · [Playground](https://www.blyx-lang.space/play) · [Compiler releases](https://github.com/Rahulchaube1/blyxxxx/releases)

## Train and monitor regression models

Install the native tools on Apple Silicon macOS or x86-64 Linux.

```sh
brew install rahulchaube1/blyx/linearfit rahulchaube1/blyx/residualwatch
linearfit train.csv --predict 5
residualwatch errors.csv --reference 100 --limit 5
```

LinearFit reads a CSV headed `x,y`. ResidualWatch reads time-ordered rows headed `actual,predicted`. Both emit JSON. An alert from ResidualWatch returns exit status 1. [LinearFit documentation](https://www.blyx-lang.space/packages/linearfit) · [ResidualWatch documentation](https://www.blyx-lang.space/packages/residualwatch)

## Train a dense network

Install the CPU trainer and Blyx model generator on Apple Silicon macOS or x86-64 Linux.

```sh
brew install rahulchaube1/blyx/blyxtorch
blyxtorch --version
blyxtorch emit 2,8,3 softmax relu > classifier.blyx
```

The default network trains directly on two-feature binary data. [BlyxTorch training guide](https://doc.blyx-lang.space/guide/blyxtorch)

## Export tensor workflows with Flightdeck

Install Flightdeck on Apple Silicon macOS or x86-64 Linux. List the 50 workflows, then export an AdamW training step for two tensor shapes.

```sh
brew install rahulchaube1/blyx/flightdeck
flightdeck list
flightdeck bundle adamw-step 2x3 1x4 > adamw.mlir
```

The module exposes `@main_2x3` and `@main_1x4`. To export a single shape with the entry point `@main`, use `flightdeck adamw-step 2 3`. [Flightdeck workflows and IREE execution guide](https://github.com/Rahulchaube1/blyx-flightdeck#run-a-workflow)

## Install the framework and library sources

The collection includes 215 frameworks and 209 libraries. Each project has a runnable example, its expected output and a vendor directory you can copy into your own program. Each framework includes an installation check and a batch example. Use the hosted Blyx CLI, Rust and a host linker to compile the numerical examples.

```sh
brew install rahulchaube1/blyx/blyx-packages
blyxc native-run "$(brew --prefix rahulchaube1/blyx/blyx-packages)/share/blyx/moments/main.blyx"
```

Moments prints 3, 12 and 2 on separate lines. [Individual packages in Conda](https://rahulchaube1.github.io/blyx-packages/) · [Release files and checksums](https://github.com/Rahulchaube1/blyx-packages/releases)

## Connect with Rahul Chaube

[Portfolio](https://www.rahulchaube1.com/) · [GitHub](https://github.com/Rahulchaube1) · [LinkedIn](https://www.linkedin.com/in/rahulchaube1) · [Hugging Face](https://huggingface.co/oncody) · [X](https://x.com/RahulChaube_) · [EverestQ](https://www.everestqai.com/) · [Contact](https://www.rahulchaube1.com/contact)

[Blyx website](https://www.blyx-lang.space/) · [BlyxTorch](https://www.blyx-lang.space/packages/blyxtorch) · [Handbook](https://doc.blyx-lang.space/) · [Community](https://www.blyx-lang.space/community)

Support Rahul’s open-source work through [GitHub Sponsors](https://github.com/sponsors/Rahulchaube1) or [Buy Me a Coffee](https://buymeacoffee.com/rahulchaube).
