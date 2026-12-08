Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742802;
	b=RsfQlGNr00oJXDEHZlWrXcPAq8T1wju1Z5FBa7N1lJOOR1pWlYq9v8yBJZdPGDz602qn
	 o+9ImGad8PCvXau5OJiYluY9MZNQ9izX6omCWRXiJGBgIH4Y8kYkjjDPpzzXEQv+Ulck2
	 s3j5I3FxnI1XG+BzDiep13odK49NkxlsDEJdpom8HqfFtwM4PGs4QQ02prsNheJsJzB8t
	 qgSsoWpgpOzv5r7qg/XEeThjYy85B+tUJGg9CvBQ+1DPmGCEElqDd7gq592UhzdbWg+Bx
	 paebthMes7OOq1K6aYkGB8myQa8IUBTbniXUjZSNlM+q6X94sKKzOnrrWxV4bz7QBSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742802;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ynG32JFB/CLMV2FNcWa8Mecb75Ur4qXrjVsD6EUqjCs=;
	b=pWUoUBtyTqZVk78NnSI3a1Al6U/vV/T5m/THFh6Po5oRP+qwJc6Jfqq2nvo4VWuWMCPY
	 pmpDUpAbyStHnBxYEgWW/SZNUqd4IUl3evC+K8VMxiDhupRzrJSzVnVNPLw+Yf9Hgmrqz
	 anA84/aOVQSwub1fWqF+yl+ZSlEfM8pVAlZVe3+mqxKjpmwxzms7fpdgcRJYqY+tkojkU
	 E+6lg7EbNi5Rc8zH/2qJniGcCrnGTGExv1rbF6tlFSSvhqm0U7PK47zORSCRrwrPakYLE
	 NF+bSzzsGlMeWkCFnG/yqgAdwguwSDYwK6Y747tUHXIVak1KI5Si0MhPB37laOG60Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4AkY48W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B35606A32D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 15:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4AkY48W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E6B1F00A04;
	Tue,  8 Dec 2026 15:13:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742802;
	bh=ynG32JFB/CLMV2FNcWa8Mecb75Ur4qXrjVsD6EUqjCs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V4AkY48WRqGWqdlHvXGnQ5LemAFS/NhRLQ38olh7MQfaMIDl2YjAeEpTE4W2XW6gD
	 qXmf9P8O78plW7as751GwP2TojK5XvJs3AXW5EMcp+MheU0pk4T8Y3Ds7P/e9FFa3h
	 NN5oKji4nIt1TdQc/uBMaI2DC1cU5S+XINtoSZE+et1hE5/9AuA9Kb2fWYQ4jDtY6z
	 ym4KKhXLClk9MrzHFfzG2X1dg/P7ku6aaCGYqxPSF/CQxxt6MDsDYlR3J53ESejZ2O
	 NGu5o/slU0QuNGu5NOwLEtox5zZ4NcdI92ll2Ehb95tRXl0ZbsXEeC3WjJvptJlSG6
	 EFGi1Sr+f1mFA==
Message-ID: <sashiko-outbox-256854@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] perf python: Honor perf script --demangle and
 --demangle-kernel
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208145953.3851265-12-jremus@linux.ibm.com>
References: <20261208145953.3851265-7-jremus@linux.ibm.com>
 <20261208145953.3851265-12-jremus@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 15:13:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf python: pyrf_event__copy() leaves lazy lookup using wrong
  demangle
--

commit f8aa0e13425d961698ea4f024b9faa227f1dd9bd
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Honor perf script --demangle and --demangle-kernel

This commit adds demangle and demangle_kernel arguments to perf.session,
defaulting to the PERF_SYMBOL_DEMANGLE and PERF_SYMBOL_DEMANGLE_KERNEL
environment variables set by perf script.

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index 10694793bcc00..7ffbb07472b3b 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c

[ ... ]

> @@ -5228,6 +5245,8 @@ static PyObject *pyrf_session__new(PyTypeObject *ty=
pe, PyObject *args, PyObject
>  	symbol_conf.use_callchain =3D true;
>  	symbol_conf.inline_name =3D psession->inline_name;
>  	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
> +	symbol_conf.demangle =3D psession->demangle;
> +	symbol_conf.demangle_kernel =3D psession->demangle_kernel;
>  	pyrf_max_stack =3D psession->max_stack;

[ ... ]

> @@ -5301,6 +5320,8 @@ static PyObject *pyrf_session__find_thread_events(s=
truct pyrf_session *psession)
>  	symbol_conf.symfs =3D psession->symfs ?: "";
>  	symbol_conf.inline_name =3D psession->inline_name;
>  	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
> +	symbol_conf.demangle =3D psession->demangle;
> +	symbol_conf.demangle_kernel =3D psession->demangle_kernel;
>  	pyrf_max_stack =3D psession->max_stack;

[Severity: Low]
Can overwriting the global symbol_conf.demangle and
symbol_conf.demangle_kernel here cause lazy symbol lookups on retained
events from an earlier session to use the wrong demangle settings?

When a sample callback retains a perf.sample_event, pyrf_event__copy()
resolves pevent->al and pevent->callchain while the first session is
active, but leaves pevent->sample->addr unresolved.

If a second perf.session with different demangle settings is then
created or processed, accessing addr_symbol on the retained event runs
pyrf_sample_event__resolve_addr_al() -> thread__find_symbol_fb() ->
dso__load() -> want_demangle() under the second session's symbol_conf.

Any previously unloaded DSO is then loaded with the wrong (mangled vs.
demangled) symbol names, which remain cached in that DSO's symbol table
for later lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208145953.3851=
265-7-jremus@linux.ibm.com?part=3D5
