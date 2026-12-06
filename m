Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796584363;
	b=NvkjneERym0MDz//looP3afzmGkY9IAFD6E4FCMx2PiNcIQcOma867DsnHeM6yoqD0y2
	 Jg0CYFBseX7dM2F1hsP7AXlltUUjOG7ECQLeGxKzPkTLKXVNP+XSaE8guyVKcCiEA+QB2
	 s84oDkWrxS/qK37oAr6CG2Q8/MIuHO+qVB1nBoxptDM8oo4d1bW2QI4TvxQhhL8/8hp20
	 hDTCHNu3fak52J/FSZCpRUXf5jy6kA3bDzyxR4XHnluQhf8EJRBRojlCj6mSMTYGcwnAk
	 oUJtu+42kuPnW+2DCdxbzOOPIj+IKWPIPmjpWhF24TbVnT36heX1LUchw4QElcs4ndw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796584363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Nlq4c29H/vtFNBW+saZiLOv4TG3CVENmc+cOGvEzb6I=;
	b=bvldwFrWzCXjZi6H62whlheY2nOnOm0zX0w4HVb7MhE2UZ9rm7NNvHK+lvIzx+S13IdW
	 JtHH6x9FSaOWz+7QOSbjaoQKTl4QaDXe92k/dxTmePyhwwYzZFxhckn/2NNojG/JNXmRz
	 7P4U+X/yPJtoPXV0J6biD0UEmNtokDa5jc0IO76uKEiLQpqCCJ06aLVyp2vwRa1sSJ8IV
	 ljBs3kXQ3kp2jYRMVpm0n2KKhYFyrprDwQvVj+azMPvQaHUw8c405XiW5fXMoh+Ph8HiI
	 q/nNM4pvTPob4UtV3cgRfXl2PHruBG3+5CUgAf2h0w67Bk9QnDtSZghQiASm77yjyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/INJuyd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC61606A31F
	for <linux-perf-users@vger.kernel.org>; Sun,  6 Dec 2026 19:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/INJuyd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8FE41F0093B;
	Sun,  6 Dec 2026 19:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796584362;
	bh=Nlq4c29H/vtFNBW+saZiLOv4TG3CVENmc+cOGvEzb6I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k/INJuydqkeJrbCSt04qBmw1oNl9ZHX9Npq7esqS6o29oPYmrEobyY7KLO5ko6DK8
	 mPWmNhdj+EjakrjfJAtCe4/wr3t4CktnBOsZ9ga8dyldEfHJpUOuUK+LrVVvS6spZu
	 ByOL0T728CRHUloOaOjPbUwCuPrNcSGAD1o248BPHOwZ6ltSzX+qkt1/X6vLBnfhJS
	 5hiTXQjrgTBp0vhuNvRNNfHOfYvu/PNiMoSk0uK8rtIeSH11t3x4ATuexXB6QeeSsA
	 9hXDEyIcY+gCzye7LhBmOTFdVZO7abYH0vl6GrAvkI/M5Gl3fic5XD6TzhbGQNd3nK
	 g/iV83h8yTIZw==
Message-ID: <sashiko-outbox-252760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 9/9] perf tests make: Only run shellcheck, mypy and
 pylint in pure builds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261206185123.4143797-10-irogers@google.com>
References: <20261206185123.4143797-1-irogers@google.com>
 <20261206185123.4143797-10-irogers@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:12:42 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf tests make: chaining && breaks make_doc and make_doc_O
  unconditionally
- [Low] perf tests make: tarpkg still runs linters despite commit
  message claim
--

commit 92e124d9b382b1eb0e803074c1e25836440bbb45
Author: Ian Rogers <irogers@google.com>

perf tests make: Only run shellcheck, mypy and pylint in pure builds

This commit passes NO_SHELLCHECK=3D1 NO_MYPY=3D1 NO_PYLINT=3D1 to build tar=
gets
in tools/perf/tests/make other than make_pure and make_pure_O, and chains
&& through the build and test commands in $(run), make_with_gtk4,
make_static, and $(run_O) so make failures are not discarded.

> Pass NO_SHELLCHECK=3D1 NO_MYPY=3D1 NO_PYLINT=3D1 to every build target in
> tools/perf/tests/make except make_pure and make_pure_O (including
> make_with_gtk4, make_static, make_kernelsrc, make_kernelsrc_tools, and
> the auxiliary python_perf_target, clean, and feature-dump sub-makes).
> This keeps full linter coverage once in out-of-tree builds (make_pure_O,
> exercised by build-test and build-test-tarball) and once in in-tree
> builds (make_pure), while eliminating redundant linter runs and version
> probing across all other configurations.

[Severity: Low]
Should tarpkg also pass NO_LINT_OPT, or be noted as an exception in the
commit message?

tools/perf/Makefile runs tarpkg before out in build-test (and tests/make
all runs it too).  tarpkg invokes tools/perf/tests/perf-targz-src-pkg,
which runs make -C $TMP_DEST/perf*/tools/perf without NO_LINT_OPT, so
shellcheck, mypy, and pylint still run a second time in build-test.

> diff --git a/tools/perf/tests/make b/tools/perf/tests/make
> index 491a0813b6307..22f730c007fdf 100644
> --- a/tools/perf/tests/make
> +++ b/tools/perf/tests/make

[ ... ]

>  $(run):
>  	$(call clean)
>  	+@TMP_DEST=3D$$(mktemp -d); \
>  	trap 'rm -rf $@ $$TMP_DEST; exit 130' INT TERM; \
> -	cmd=3D"cd $(PERF) && $(MAKE_F) $($@) $(PARALLEL_OPT) $(O_OPT) DESTDIR=
=3D$$TMP_DEST"; \
> +	cmd=3D"cd $(PERF) && $(MAKE_F) $($@) $(call lint_opt,$@) $(PARALLEL_OPT=
) $(O_OPT) DESTDIR=3D$$TMP_DEST"; \
>  	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$c=
md > $@ && \
> -	( eval $$cmd ) >> $@ 2>&1; \
> -	echo "  test: $(call test,$@)" >> $@ 2>&1; \
> +	( eval $$cmd ) >> $@ 2>&1 && \
> +	echo "  test: $(call test,$@)" >> $@ 2>&1 && \
>  	$(call test,$@) && \
>  	rm -rf $@ $$TMP_DEST || (cat $@ ; false)

[ ... ]

> @@ -434,10 +439,10 @@ endif
>  	+@TMP_O=3D$$(mktemp -d); \
>  	TMP_DEST=3D$$(mktemp -d); \
>  	trap 'rm -rf $@ $$TMP_O $$TMP_DEST; exit 130' INT TERM; \
> -	cmd=3D"cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(PARALLEL_OPT) =
O=3D$$TMP_O DESTDIR=3D$$TMP_DEST"; \
> +	cmd=3D"cd $(PERF) && $(MAKE_F) $($(patsubst %_O,%,$@)) $(call lint_opt,=
$@) $(PARALLEL_OPT) O=3D$$TMP_O DESTDIR=3D$$TMP_DEST"; \
>  	printf "%*.*s: %s\n" $(max_width) $(max_width) "$@" "$$cmd" && echo $$c=
md > $@ && \
>  	( eval $$cmd ) >> $@ 2>&1 && \
> -	echo "  test: $(call test_O,$@)" >> $@ 2>&1; \
> +	echo "  test: $(call test_O,$@)" >> $@ 2>&1 && \
>  	$(call test_O,$@) && \
>  	rm -rf $@ $$TMP_O $$TMP_DEST || (cat $@ ; false)

[Severity: Medium]
Does chaining && here cause make_doc and make_doc_O to fail
unconditionally?

run and run_O unconditionally include make_doc and make_doc_O (with
test_make_doc and test_make_doc_O set to true).  Previously those passed
because the semicolons discarded the non-zero exit status from make doc.

In tools/perf/Makefile.perf, MAKEFLAGS +=3D -r disables built-in rules when
$(DOC_TARGETS) runs $(MAKE) -C $(DOC_DIR) O=3D$(OUTPUT) all.  In
tools/perf/Documentation/Makefile, all depends on info, which requires
$(OUTPUT)perf.info even though no rule exists to build it.

Out-of-tree make_doc_O also lacks a rule for $(OUTPUT)perf.texi because
the .texi rule omits $(OUTPUT), and make_doc never checks for optional
doc tools such as asciidoc or xmlto.  This regression breaks make
build-test, make build-test-tarball, and tests/make on every host.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206185123.4143=
797-1-irogers@google.com?part=3D9
