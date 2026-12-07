Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665701;
	b=Gf1FTSQuAsyf/BKBZpq2CZ+T6MgK4BRSGNPK1A2wEUkkwvSHDCn7Epsg4e/Do2WKccWz
	 kgR0UckYxdHXmtZY+h84p8yPa+sUkIhFRbSvtbOGewVFqQSJ8kUDDK7DIOish1SQJ64YU
	 m4Mi8of7XBmFzANIQ7b5Ef/bko2PXgEXcgnnStZEzVDRkQyex3b3M40aw9PM5LZJci6uY
	 avJTUdORF/dssiOABxTSgC6plru/ixPbsR1tUdnDqv3Uj6OY7HSMNooRYB7n0J/zzVmfH
	 BK5uzIjCVh75iJRouWfJEHSiBi+EbbyiQiTd0cgmpT54z7Y6d0DQtJxDmMej7aP/5Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665701;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0k7b5ZiU12zBpOHHGcPvbMGEJFD2lvMSNYnIN0yjIBY=;
	b=pbc+iwLlHUCAgBn6sTsdA48Xq+3mT/23Izeb1sa2kmUOxKFYojFgwCeS8G4Ii1bIQ31r
	 X3/iDKoh6p2wzrVXx9ipIvdPWDUDfTLWnlksXSTncdPl4gyeGin2tvme5roXCc6nX/sTl
	 i2PT/oytNIuJzI8LYiHyLi3eD1sagiS1nJ/NGIGUnyojLe9gwILOGKAusUATpcSt82b5P
	 V2mq80j7xP7NnonCfrDBn79spy291H17HI3j8YU1YmJ+b/0N3fLoeHFzd7YgrlyjblYt8
	 Sp7cvGobwcBb+O1bm0Q/hLklSYPaxw/KejZCgz3cnEgtMwNbGF8qbVP+fOmkHh1SryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwxPbIFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4791F606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lwxPbIFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71F41F0093B;
	Mon,  7 Dec 2026 17:48:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665700;
	bh=0k7b5ZiU12zBpOHHGcPvbMGEJFD2lvMSNYnIN0yjIBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lwxPbIFcp+/i13Tg3XseyDiEgRnayS2IVrpUpZ+YXGxlDRIljR1NpGNuhRfUiF721
	 e6udDCddeKjrDUF5hI7lxADw6dM5x7+kxoBt8//kKa4IIXG/4lzQDmhF/yP05Nui6E
	 kuT9Pwba41fmP5oxrtnbVN6KM8g/WITjih+VcirXbTZLV069YAkp0hqVVeXOb3Is/k
	 TJPrpbZw2QuihB3lJ8Q6jjF9eomOLXFSuPok+33IFWCE6k54KN0nd/GywVdrHxworw
	 kH2cEz2xLb4Mnr70Dvxk0zwdsjBuB6lauIaLVFcsHywmwdf6ZVFOtwM0RvDOeJrH0E
	 r83VP4XHSL61Q==
Message-ID: <sashiko-outbox-254652@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/5] perf python: Honor perf script --max-stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Remus" <jremus@linux.ibm.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207155926.2451656-12-jremus@linux.ibm.com>
References: <20261207155926.2451656-7-jremus@linux.ibm.com>
 <20261207155926.2451656-12-jremus@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:48:15 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf python: max_stack=3D0 triggers heap overflow in
  libdw__get_entries()
--

commit 18b00e98ff17cc3c2f5c2531476d91e258d37647
Author: Jens Remus <jremus@linux.ibm.com>

perf python: Honor perf script --max-stack

This commit adds a max_stack keyword argument to perf.session and forwards
perf script's --max-stack setting through the PERF_MAX_STACK environment
variable, replacing the fixed PERF_MAX_STACK_DEPTH limit when resolving
callchains.

> diff --git a/tools/perf/util/python.c b/tools/perf/util/python.c
> index 78704946a03cd..b60694e9c7d0a 100644
> --- a/tools/perf/util/python.c
> +++ b/tools/perf/util/python.c

[ ... ]

> @@ -4989,22 +5016,39 @@ static PyObject *pyrf_session__new(PyTypeObject *=
type, PyObject *args, PyObject
[ ... ]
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
Can allowing max_stack=3D0 here (and via PERF_MAX_STACK below) overflow
ui->entries[] in libdw__get_entries()?

On a DWARF callchain with max_stack=3D0, pyrf_sample_event__resolve_callcha=
in()
reaches libdw__get_entries(), which lacks a max_stack <=3D 0 check.  It
allocates zero ui->entries[] slots and sets ui->max_stack to 0:

tools/perf/util/unwind-libdw.c:frame_callback() {
    ...
	return entry(pc, ui) || !(--ui->max_stack) ?
	       DWARF_CB_ABORT : DWARF_CB_OK;
}

Because entry() runs first, it writes frame 0 to ui->entries[ui->idx++] out
of bounds, and --ui->max_stack then decrements 0 to -1 so unwinding continu=
es
overflowing the heap.

Additionally, on 32-bit hosts, allowing values up to INT_MAX can wrap size_t
in the zalloc() calculation in libdw__get_entries() and
__libunwind_arch_unwind_info__new_i386(), producing an undersized buffer and
an immediate out-of-bounds write.

Returning early when pyrf_max_stack is 0 (or guarding max_stack <=3D 0 in
libdw__get_entries()) and capping the upper bound would avoid both overflow=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207155926.2451=
656-7-jremus@linux.ibm.com?part=3D5
