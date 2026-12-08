Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743009;
	b=ui+hJtkwY9C88hPYer/2s93Gzv/kcNv4Lt8Hwg0gcWC3zmIAwDK48ST6CcBMRVFMuneH
	 G02hgu86ZIscXMvqC/HKKr4djBcfF2xlsiMoYpsFhERZn4ATyyDQim+wa5D/oPYGHPKqC
	 44A0MZ8nuFb0K9nUK5LcWW3nnPZzsr2fXQaKeni0VGcuDZygqlPMYhTBbpIPHm2g9d17E
	 TLlcByKfnSNiKhIaTMouZqTWL4jR5+QIdaV0IIA4VrWSFc8ioCrqNzKf53rBo1+CyN2PZ
	 HeiOpxC7zZGhTMNTC26DH3kp4DILx3TO7wO/Ek8cXMsMuyW39wYf3aDDnuOXXz6/VmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TeRg9aN4QWyqgjou8ssmkIxTlZn3iADnvLuBnsuImpg=;
	b=JFZYIHdwx7H1lYcgPej51u/f5x4/KnYlLhtH1yFYbGmu4Fno+nRLwi3YU4frmISvBdwF
	 bp/yamB3BLJkquts5nJPxaxPIj9W/UtHc6RqRo5h1s4iHNnt90krKQSwWosyXKD9R2MwU
	 NSr0Gnq+58NajptWnTTmB9rMKUUvpqrbNHAC8B7eDUHIPe/DxfFfgEvd1pxS0321FU8CU
	 8d1On5GB1EYmRHOah0rExAoJxg5UIdUHK7SQn2UBsuDv2OjyqBGZZXMcTRVlldJfmI/jT
	 LX4OSaZdT1C8b7MyGyUsN5kxwhxKxJhnW1lIANruTRn6g6E0lnlAuZDez8nnWBVwQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWFWbsAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C583606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 15:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWFWbsAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 970451F00A06;
	Tue,  8 Dec 2026 15:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743008;
	bh=TeRg9aN4QWyqgjou8ssmkIxTlZn3iADnvLuBnsuImpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oWFWbsAWzaXaqQCT5CSrtvwnOowGunmTfelWWeXxpGchqLggy0gi2refUTqlIWbIh
	 g3Yn4oyd9BvrIHBbHwhI1fe3b0Ik+0eqf1evusHeNUjHnsNE7+NFWN6ZsdpOvNGVWH
	 c89Kq/ezNFag1HJNodIyUX78IzuXJPTauqJpGboSDl66INWKXbBCfF4nmpTmaXPYRi
	 cDzGhsIc5OF4d5NkZnF/IDcO32mHSLFDcl9bVXXbpXI5EpH9iwsgINj7x0ncGV9Yg+
	 8jFW9p40nwJIU7+6VMrnN91VeVRqUfWv2c0G0eb+Gt2U5MqOPdnAfcXiihAekG2HNJ
	 szE3qAD82L6/Q==
Message-ID: <sashiko-outbox-256864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/5] perf python: Honor perf script --max-stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208145953.3851265-8-jremus@linux.ibm.com>
References: <20261208145953.3851265-7-jremus@linux.ibm.com>
 <20261208145953.3851265-8-jremus@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 15:16:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf python: max_stack=3D0 triggers heap overflow in
  libdw__get_entries()
- [Medium] perf python: INT_MAX max_stack overflows 32-bit unwinder
  zalloc()
--

commit 84781de871fa1977471253a6c678a0ccfbb0c97d
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Honor perf script --max-stack

This commit adds a max_stack keyword argument to perf.session and forwards
perf script's --max-stack value via the PERF_MAX_STACK environment variable,
passing it to thread__resolve_callchain() instead of hardcoding
PERF_MAX_STACK_DEPTH.

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index 60dbe2dad5eb8..57d7e67ba902c 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c
> @@ -1081,6 +1081,12 @@ static PyTypeObject pyrf_callchain__type =3D {
>  	.tp_as_sequence	=3D &pyrf_callchain__sequence_methods,
>  };
> =20
> +/*
> + * Maximum number of callchain entries to resolve, set from the active
> + * perf.session like the symbol_conf settings.
> + */
> +static int pyrf_max_stack =3D PERF_MAX_STACK_DEPTH;
> +
>  static int pyrf_sample_event__resolve_callchain(struct pyrf_event *peven=
t)
>  {
>  	struct callchain_cursor *cursor;
> @@ -1095,7 +1101,7 @@ static int pyrf_sample_event__resolve_callchain(str=
uct pyrf_event *pevent)
> =20
>  	cursor =3D get_tls_callchain_cursor();
>  	if (thread__resolve_callchain(pevent->al.thread, cursor, pevent->sample,
> -				      NULL, NULL, PERF_MAX_STACK_DEPTH) !=3D 0)
> +				      NULL, NULL, pyrf_max_stack) !=3D 0)
>  		return 0;
> =20
>  	callchain_cursor_commit(cursor);

[Severity: Medium]
Can passing pyrf_max_stack =3D=3D 0 here overflow ui->entries[] in
libdw__get_entries()?

pyrf_session__new() accepts max_stack=3D0 (including PERF_MAX_STACK=3D0 from
perf script --max-stack 0) and passes 0 to libdw__get_entries() on DWARF
callchain samples.  Unlike libunwind__get_entries(), libdw__get_entries()
has no max_stack <=3D 0 guard, so it allocates zero entries[] elements.

In frame_callback(), entry(pc, ui) runs before !(--ui->max_stack), writing
out of bounds into ui->entries[0] and decrementing ui->max_stack to -1 so
unwinding continues past the heap buffer.

Returning early here when pyrf_max_stack =3D=3D 0 (or guarding max_stack <=
=3D 0
in libdw__get_entries()) would avoid the overflow.

[ ... ]

> @@ -4965,19 +4992,35 @@ static PyObject *pyrf_session__new(PyTypeObject *=
type, PyObject *args, PyObject
>  	PyObject *call_return =3D NULL;
>  	char *itrace_str =3D NULL;
>  	char *vmlinux_str =3D NULL, *kallsyms_str =3D NULL, *symfs_str =3D NULL;
> +	PyObject *max_stack_obj =3D NULL;
> +	long max_stack_arg =3D -1;
>  	static char *kwlist[] =3D { "data", "sample", "stat", "context_switch",
>  				  "call_return", "itrace", "vmlinux", "kallsyms",
> -				  "symfs", NULL };
> +				  "symfs", "max_stack", NULL };
>  	struct pyrf_session *psession;
>  	struct perf_session *session;
> =20
> -	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzz", kwlist,
> +	if (!PyArg_ParseTupleAndKeywords(args, kwargs, "O!|OOOOzzzzO", kwlist,
>  					 &pyrf_data__type, &pdata,
>  					 &sample, &stat, &context_switch,
>  					 &call_return, &itrace_str,
> -					 &vmlinux_str, &kallsyms_str, &symfs_str))
> +					 &vmlinux_str, &kallsyms_str, &symfs_str,
> +					 &max_stack_obj))
>  		return NULL;
> =20
> +	if (max_stack_obj) {
> +		max_stack_arg =3D PyLong_AsLong(max_stack_obj);
> +
> +		if (max_stack_arg =3D=3D -1 && PyErr_Occurred())
> +			return NULL;
> +		if (max_stack_arg < 0 || max_stack_arg > INT_MAX) {
> +			PyErr_Format(PyExc_ValueError,
> +				     "invalid max_stack value: %ld",
> +				     max_stack_arg);
> +			return NULL;
> +		}
> +	}

[Severity: Medium]
Can allowing max_stack up to INT_MAX here (and in pyrf_getenv_long() for
PERF_MAX_STACK) overflow the unwinder zalloc() size on 32-bit hosts?

Both libdw__get_entries() and the libunwind-arch constructors compute
sizeof(*ui) + elem_size * max_stack without overflow checks.

On 32-bit hosts, max_stack =3D 0x20000000 wraps the product to zero in
__libunwind_arch_unwind_info__new_i386(), so zalloc() succeeds with no
entry slots and ui->ui.ips[0] =3D first_ip writes out of bounds on the heap.
On 64-bit hosts, values near INT_MAX request tens of gigabytes per sample.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208145953.3851=
265-7-jremus@linux.ibm.com?part=3D1
