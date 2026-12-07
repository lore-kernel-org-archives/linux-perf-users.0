Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664140;
	b=GmCU1uSztf2KgW8Ld4FOgEiShqtc1CixgTWgPnkZaUap5lO45RTi/jINmomdr+GimKGc
	 jyaIL+O4k7hdsKmnMkYohtkUreCMhQ31ZdYWf3iNP0+9FohVoYfg95G7m0IC9juv5JuJi
	 tJh0gXhff/AQ5couDaG55nCNKhFE02kwB+hQNSECCn7LALoDSD3fJh2VCg8lOc+IBfXnO
	 b1cCuL4hjJ5pScUolEcYHgwwGUWkgGrnMH0KjRFi1LsFMZ8mxZ7KFpKcHaDVuJJjGaaxa
	 42G2n+u8GkFwEPgvMRSWoI7RYdbu1+2RIQdX0DGwJhbBAWSLbP0Givl0ICIgzHgQSZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664140;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gpARdTILKs6GgCRCB4NPuW3XAMLOB3DjZTXAC4kTHsM=;
	b=SZnt1FIqT77nsMwLgpXxAhL6PrqgjNWg3XckQMQyTn+uNdMxUerK3LrqpT200vrCXj30
	 PG/GotQBW2c952HiQNplkZ6CuIREYTJA6KAD6JhZUQwF7Xtk28ufVZsUNWKn/b2TAbbpT
	 ALHNcSMDEyj1SOlmpR5fUuLrSVVnd3YpwWPBGmXgJ1NOYq+htl+qbRorALAO9d3gvln85
	 /Z3+jfzJlkNat0OimnR/DIyS7aUCxW378x2CQOaP//P679Cn5jIi+m86vCMZK7eYlGJfO
	 6utG3vGWpjNLSECLYEjJ/k66y0EarUuqmLdEgcnz/s2VhaxFio403ITC31Mkm0AZ7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa8bNWcR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C183B606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pa8bNWcR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B9431F0093B;
	Mon,  7 Dec 2026 17:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664140;
	bh=gpARdTILKs6GgCRCB4NPuW3XAMLOB3DjZTXAC4kTHsM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pa8bNWcRBmfaXFx3Gzk3oeZPnczl/EpsM/vAMX4N0hfdSybKsjWqn0Ik9aEjW9cEj
	 xZO9pY4o7Sibv9Jkk5GsDF5u976YolxI70/wymlyRnUl/y0FYVonS1AEKhJZWkiT16
	 Xy5RD8sTeYlU80vabvPmRxHwGgumB6RFMPpWAsceX/C28JYWhFM9f5ZeIlbx5SQaQB
	 kH5V31mJBDmFpic4na3ak41lBtCL7XTgmpsK22OvzvD8S8j7mwqkac107CF7g0W35r
	 hw/Jy2aXeVyMFQhinG3LlUzUu37VX1NX9a9SVddYBJHCzpi6DVU+Z9Aq+dpxhNABQn
	 JNfiGjZfwbe0A==
Message-ID: <sashiko-outbox-254594@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] perf python: Honor perf script
 --show-kernel-path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207155926.2451656-10-jremus@linux.ibm.com>
References: <20261207155926.2451656-7-jremus@linux.ibm.com>
 <20261207155926.2451656-10-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:22:20 +0000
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
- [Low] perf python: commit message omits gecko.py show_kernel_path
  override
- [Low] perf python: pyrf_callchain_node__get_dso() reads global
  show_kernel_path
--

commit b64595108b2bfd11a8369e3b839bf701e90233a7
Author: Jens Remus <jremus@linux.ibm.com>

> perf python: Honor perf script --show-kernel-path
>
> The perf.session binding forces symbol_conf.show_kernel_path to true,
> so callchain_node.dso reports the kernel DSO by its vmlinux path.  perf
> script defaults to false and reports it as [kernel.kallsyms].
>
> Add a show_kernel_path keyword argument to perf.session.  When not
> given, it defaults to the PERF_SYMBOL_SHOW_KERNEL_PATH environment
> variable, which perf script sets from --show-kernel-path when running a
> Python script.  Otherwise it defaults to true, as before.
>
> Note that Python scripts run by perf script now see the kernel DSO as
> [kernel.kallsyms] by default, as perf script does.  Use
> --show-kernel-path to get the previous behavior.
>
> Signed-off-by: Jens Remus <jremus@linux.ibm.com>

[Severity: Low]
Should the commit message mention that tools/perf/python/gecko.py
explicitly passes show_kernel_path=3DTrue to perf.session()?

The note about gecko.py is currently only in the changelog after the
--- separator, which git strips when applying the patch.  Explaining
that gecko.py keeps show_kernel_path=3DTrue so Thread._intern_frame() can
still match '.ko)' suffixes for kernel module classification would keep
the permanent commit log complete.

[ ... ]

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index f28d565f24449..acbe6d6868d55 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c

[ ... ]

> @@ -5148,8 +5152,8 @@ static PyObject *pyrf_session__new(PyTypeObject *ty=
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
> @@ -5221,6 +5225,7 @@ static PyObject *pyrf_session__find_thread_events(s=
truct pyrf_session *psession)
>  	symbol_conf.kallsyms_name =3D psession->kallsyms_name;
>  	symbol_conf.symfs =3D psession->symfs ?: "";
>  	symbol_conf.inline_name =3D psession->inline_name;
> +	symbol_conf.show_kernel_path =3D psession->show_kernel_path;
> =20
>  	psession->callback_raised =3D false;
>  	/* Callbacks that use python acquire the GIL, see pyrf_session_tool__sa=
mple(). */

[Severity: Low]
Can overwriting the process-global symbol_conf.show_kernel_path here
retroactively alter callchain_node.dso on retained objects from an
earlier perf.session?

Unlike inline_name, which is consumed while resolving callchains,
pyrf_callchain_node__get_dso() reads symbol_conf.show_kernel_path lazily
whenever Python accesses node.dso:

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

If a script retains samples or callchains past process_events() (as
supported by pyrf_event__copy() and pyrf_call_return__new()) and later
creates or processes another perf.session with a different
show_kernel_path setting, node.dso on the retained nodes silently
switches between dso__name() and dso__long_name().

Capturing show_kernel_path on struct pyrf_callchain in
pyrf_sample_event__resolve_callchain() and pyrf_call_path__to_callchain(),
and propagating it to struct pyrf_callchain_node in pyrf_callchain__item(),
would keep node.dso bound to its originating session.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207155926.2451=
656-7-jremus@linux.ibm.com?part=3D3
