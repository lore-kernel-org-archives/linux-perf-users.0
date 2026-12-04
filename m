Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404415;
	b=ZC9bo5bsGAWLjqYRFlM2rIDz3qaZhnwGjQ/eslVroQMFnQ4s3k2YTZJgEQ1WAJ1Ili9S
	 QP54jTw50mheN5hsq+Caek97HJT2Wj8ZzXs+g7PqHPu0S3NLFLcTfiMxeyn4KzwRmeojE
	 Ol2abPKcxb8lOlMYMKY1wgRMqEN++0iKA/qJwu/+FBi4XhDe3O4f33VVJ2QEdpw1Vcw9v
	 VqdPQHFCJIm32fO0iza3muYS/fePvdIBD2BOb0EyK1y8Smtl4/UGPg77jyrQbb24gbuKG
	 N1/0fIiOm/xhCPz/FGRPbnhnWHSymzGyyTWirf6nhft8OEURcGTsE22QcaAQVxcfVNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404415;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uuzMoB/cjKSspQOyvZ/3v4bzRbkWWp0jeBVkK1h7++w=;
	b=hTADrsX8MmHW+GvPAOVjeLOD8nTfcnXfXozxoUnGwWuEbMa17v5iyXYB2AGmj3pShAgK
	 fY2O6hbjxXW3UyaXkOWqoYaBfr5iw1COjWuGmdi9eeAUn5cOOsGYmW3VhOOjDvedZee0s
	 JXboy60owIxdm6ghEQNY3BhOhvSu+UPWUSMzwuy9aNr7MYaYCpDBkbFfde5ozY7aLJSI/
	 HysiYome27sbmJMxKwLXSn0bucQMvFJcQtxoEghMExFT9aA5Oclw2BGba++w16qVrl5ye
	 +BYXVlbQkoiMs7TzRoYRnhes7jJB7frz1qlM0uZkyZZpUlNb80/39AERnGcooiwyZ0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cB0Decwr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FEC606A32C
	for <linux-perf-users@vger.kernel.org>; Fri,  4 Dec 2026 17:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cB0Decwr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47FE1F00A15;
	Fri,  4 Dec 2026 17:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404414;
	bh=uuzMoB/cjKSspQOyvZ/3v4bzRbkWWp0jeBVkK1h7++w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cB0DecwrP9Uf0Ih1NI8pOHAeUoWO7+RmfvtrzZpq4HZxAFR/lrc/UiKic/E+w2Elr
	 qJ+FPPcf+tAJ5ab6dOoYwKMIstxlol71nlC93BKaKEHvrl3z3+1SJoFtYe1EuO0vJo
	 mnjT3YsQEtA3x9q0XX+qNFmiWa+kKYArMeoFLj7OR35CJ1shv5SLHE/WMEjUPyWrzh
	 A9mYKm5KvkRi5fokwEUNdR4gEZrVUvTD6hG0F137xtRrjzwLHjTTPvx3XeL85MKakP
	 GJ5xWWAQGl2De/sqmO6+e4uHWkt7W8HK7eHpanJrIDHBYP7aPBgKhBM+i0+dp3Cio+
	 gZeW/y2Y5ckBA==
Message-ID: <sashiko-outbox-250280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] perf python: Honor perf script --show-kernel-path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261204162426.4171717-10-jremus@linux.ibm.com>
References: <20261204162426.4171717-7-jremus@linux.ibm.com>
 <20261204162426.4171717-10-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 17:13:34 +0000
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
- [Low] perf python: pyrf_callchain_node__get_dso() reads global
  show_kernel_path lazily
- [Low] perf python: default show_kernel_path=3D0 breaks gecko.py kmod
  classification
--

commit 8453e475e7deb47d13e09c143ec3ea8957b9e428
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Honor perf script --show-kernel-path

This patch adds a show_kernel_path keyword argument to perf.session,
defaulting to the PERF_SYMBOL_SHOW_KERNEL_PATH environment variable set
by perf script from --show-kernel-path, or true otherwise.

> diff --git a/tools/perf/builtin-script.c b/tools/perf/builtin-script.c
> index 2ab6b17f638e0..ccf7e3fe89349 100644
> --- a/tools/perf/builtin-script.c
> +++ b/tools/perf/builtin-script.c
> @@ -4538,6 +4538,8 @@ int cmd_script(int argc, const char **argv)
>  			if (script_itrace_opts)
>  				setenv("PERF_ITRACE", script_itrace_opts, 1);
>  			setenv("PERF_SYMBOL_INLINE", symbol_conf.inline_name ? "1" : "0", 1);
> +			setenv("PERF_SYMBOL_SHOW_KERNEL_PATH",
> +			       symbol_conf.show_kernel_path ? "1" : "0", 1);
> =20
>  			execvp(__argv[0], (char **)__argv);
>  			{

[Severity: Low]
Does exporting PERF_SYMBOL_SHOW_KERNEL_PATH=3D0 by default break kernel
module classification in tools/perf/python/gecko.py?

When perf script gecko runs without --show-kernel-path, gecko.py opens
perf.session without passing show_kernel_path, so
symbol_conf.show_kernel_path becomes false.  For kernel modules,
pyrf_callchain_node__get_dso() then returns dso__name(dso) ([modname])
instead of dso__long_name(dso) (the .ko path):

tools/perf/python/gecko.py:Thread._intern_frame():
        if (frame_str.find('kallsyms') !=3D -1 or
                frame_str.find('/vmlinux') !=3D -1 or
                frame_str.endswith('.ko)')):
            category =3D self.kernel_category

Uncompressed kernel module callchain frames now format as
"symbol (in [modname])" rather than ending in ".ko)", so they fall
through to user_category instead of kernel_category in Firefox Profiler
output.

[ ... ]

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index b5426dfaee01f..18a8468c0eb28 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c

[ ... ]

> @@ -5147,8 +5151,8 @@ static PyObject *pyrf_session__new(PyTypeObject *ty=
pe, PyObject *args, PyObject
>  	symbol_conf.kallsyms_name =3D psession->kallsyms_name;
>  	symbol_conf.symfs =3D psession->symfs ?: "";
>  	symbol_conf.use_callchain =3D true;
> -	symbol_conf.show_kernel_path =3D true;
>  	symbol_conf.inline_name =3D psession->inline_name;
> +	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
> =20
>  	/* Reading the header of a pipe may block, let other python threads run=
. */
>  	pyrf_session__active =3D psession;
> @@ -5220,6 +5224,7 @@ static PyObject *pyrf_session__find_thread_events(s=
truct pyrf_session *psession)
>  	symbol_conf.kallsyms_name =3D psession->kallsyms_name;
>  	symbol_conf.symfs =3D psession->symfs ?: "";
>  	symbol_conf.inline_name =3D psession->inline_name;
> +	symbol_conf.show_kernel_path =3D psession->show_kernel_path;

[Severity: Low]
Can overwriting the process-global symbol_conf.show_kernel_path
retroactively alter callchain_node.dso on retained objects from an
earlier session?

Unlike the other symbol_conf fields, symbol_conf.show_kernel_path is read
lazily in pyrf_callchain_node__get_dso() when Python accesses node.dso.
Because pyrf_event__copy() and pyrf_call_return__new() allow resolved
callchains to outlive a callback or process_events(), creating or
processing a second perf.session with a different show_kernel_path value
silently switches the DSO names reported by retained callchain_node
objects from the first session.

Capturing show_kernel_path on struct pyrf_callchain in
pyrf_sample_event__resolve_callchain() and pyrf_call_path__to_callchain()
and propagating it to struct pyrf_callchain_node would keep node.dso
bound to its originating session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204162426.4171=
717-7-jremus@linux.ibm.com?part=3D3
