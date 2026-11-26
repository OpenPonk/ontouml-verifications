# OpenPonk: OntoUML Verifications

[![Nightly](https://github.com/OpenPonk/ontouml-verifications/actions/workflows/nightly.yml/badge.svg)](https://github.com/OpenPonk/ontouml-verifications/actions/workflows/nightly.yml) [![Coverage Status](https://coveralls.io/repos/github/OpenPonk/ontouml-verifications/badge.svg?branch=master)](https://coveralls.io/github/OpenPonk/ontouml-verifications?branch=master)

OntoUML syntax/semantics verification rules, ontological anti-pattern detection, and diagnostic UI extending [`class-editor`](https://github.com/OpenPonk/class-editor). Included automatically in `class-editor` (`complete`) and all-in-one builds.

## Installation

See [openponk.org/#direct-installation](https://openponk.org/#direct-installation) for the supported Pharo version.

```smalltalk
Metacello new
	baseline: 'OpenPonkOntoUMLVerifications';
	repository: 'github://OpenPonk/ontouml-verifications';
	load.
```

## Documentation

Part of the [OpenPonk](https://openponk.org) platform. For architecture, the repository catalog, and contributing guidelines, see [`OpenPonk/.github`](https://github.com/OpenPonk/.github/blob/main/profile/README.md).
