Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742630;
	b=AqYA9yNMACTHJgRxlUKS7yELiSlblvaCHDfz9+aZMZiQ3NRe0p1ZJ3IDkFhfiCOM5Frg
	 efALhdmSNg3x56ErtZbZdfMUSHz3+XwEPIcElRbaSevAX9U95mbyEJMbxi7S1cvubiaS/
	 YgLDbe6XP+m/EgHcAt8i1NnieYvkpbkramTUc3+/lpMuK/2P5k3wFmOFc8LrU5J7WZUDT
	 5xgJodPh9s/18+6U4/8fUuDyqwYUePw1m9Z8XhjsB88KhR4AhFHQN8WZQmUW39eq7xTfG
	 bJQ0ZWm7/OkJx0z0PvMNVB1rzcHHE2Gh5TY9cWlV7a0FnzfoKQJfijjywFwjNMLb9YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742630;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+8AeFMHjcIhzfi5jaI8g3TDrVOgpQeLwslLhfYyefJc=;
	b=2Cetm876XDkZzsRwh5HrW76ZV4n8b17ySdq3UJiphUJ2P19yCQ3weH0qn7eIoVEc9I0v
	 pEFpLfB9KPshRC3FFk4ix7aTkjG33xAxyjNHw2FGc81hLjzLH75hpZbqRVbRZYfeDYjHD
	 DDtcLF1rzer/5rj9Vs70r4NIlzZAGQBi2pZGQOzakZMMR03d8LWvdD/qbVcS5TnKltwAz
	 F4S2Z4fbr+58DrKaK26XbsY34MZ84Y8iH4NsNvnzpbl1z2NsuEziEkrkibQsK/Y5Tln6Y
	 WpE0vLFVg3uTJU1AmHdBneySsAza3sDmdw+RuDitDaaH+sLPIvvNrTR6Qk9Myal/Ybw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvAXz3+e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F57606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 15:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZvAXz3+e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260EB1F0092B;
	Tue,  8 Dec 2026 15:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742630;
	bh=+8AeFMHjcIhzfi5jaI8g3TDrVOgpQeLwslLhfYyefJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZvAXz3+ehxfgztmGKJxMVsP3IeE/gbwMJMC75kZ7e8k7KHtrNu9u0cHxKXalLc6ZP
	 BBSuttvUvf4rQRUBeTW3+96MX4ZubeAqvhGgk7XfYlkkeanAePULTatkm5YmxoSc2d
	 ffmK5QC6hSULE2hXxQAQ7LtdEiQ/UbA5L6gtghmIvRACE89rCqLCLfTpleXzjuaXN0
	 ERI2UaMrwNhKFgwzD2oIyB2VigAJtV7XTnJfOJcZgsaoDLpSkXl2u4Z1r6tgij5hly
	 VbnD0DTp6lIFeQVuPGFN+oURloVOkyn4XNQB6iWmE8DUtyhQwj3Zqru4/kY3LmgIU4
	 lHWxpZy2W83XQ==
Message-ID: <sashiko-outbox-256848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] perf python: Honor perf script
 --show-kernel-path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208145953.3851265-11-jremus@linux.ibm.com>
References: <20261208145953.3851265-7-jremus@linux.ibm.com>
 <20261208145953.3851265-11-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:10:29 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] perf python: pyrf_callchain_node__get_dso() reads global
  show_kernel_path
- [Low] perf python: commit message omits gecko.py show_kernel_path
  override
--

commit 666cad96e522fc3c05c1908db46f136980f744a9
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Honor perf script --show-kernel-path

This commit adds a show_kernel_path argument to perf.session, defaulting to
the PERF_SYMBOL_SHOW_KERNEL_PATH environment variable exported by perf
script from --show-kernel-path, and updates gecko.py to pass
show_kernel_path=3DTrue.

> Note that Python scripts run by perf script now see the kernel DSO as
> [kernel.kallsyms] by default, as perf script does.  Use
> --show-kernel-path to get the previous behavior.

[Severity: Low]
Should the commit message mention that tools/perf/python/gecko.py passes
show_kernel_path=3DTrue to opt out of this new default?  gecko.py needs full
.ko paths in Thread._intern_frame() to classify kernel modules, and right
now that change is only noted below the --- separator where git strips it.

[ ... ]

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index be74660513311..10694793bcc00 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c

[ ... ]

> @@ -5217,8 +5226,8 @@ static PyObject *pyrf_session__new(PyTypeObject *ty=
pe, PyObject *args, PyObject
>  	symbol_conf.kallsyms_name =3D psession->kallsyms_name;
>  	symbol_conf.symfs =3D psession->symfs ?: "";
>  	symbol_conf.use_callchain =3D true;
> -	symbol_conf.show_kernel_path =3D true;
>  	symbol_conf.inline_name =3D psession->inline_name;
> +	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
>  	pyrf_max_stack =3D psession->max_stack;
> =20
>  	/* Reading the header of a pipe may block, let other python threads run=
. */
> @@ -5291,6 +5300,7 @@ static PyObject *pyrf_session__find_thread_events(s=
truct pyrf_session *psession)
>  	symbol_conf.kallsyms_name =3D psession->kallsyms_name;
>  	symbol_conf.symfs =3D psession->symfs ?: "";
>  	symbol_conf.inline_name =3D psession->inline_name;
> +	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
>  	pyrf_max_stack =3D psession->max_stack;
> =20
>  	psession->callback_raised =3D false;

[Severity: Low]
Can overwriting the global symbol_conf.show_kernel_path here retroactively
change callchain_node.dso on retained objects from an earlier session?

Unlike inline_name and pyrf_max_stack, which are consumed eagerly while
resolving callchains, pyrf_callchain_node__get_dso() reads the global flag
lazily on every .dso access:

tools/perf/util/python.c:pyrf_callchain_node__get_dso() {
    ...
		if (dso) {
			if (symbol_conf.show_kernel_path && dso__long_name(dso))
				dsoname =3D dso__long_name(dso);
			else
				dsoname =3D dso__name(dso);
		}
    ...
}

If a script retains samples or callchains past process_events() and then
creates or runs another perf.session with a different show_kernel_path,
later reads of callchain_node.dso on the earlier objects switch between the
short name and the full path.

Capturing show_kernel_path on struct pyrf_callchain in
pyrf_sample_event__resolve_callchain() and pyrf_call_path__to_callchain()
and propagating it to struct pyrf_callchain_node in pyrf_callchain__item()
would keep each node bound to its originating session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208145953.3851=
265-7-jremus@linux.ibm.com?part=3D4
