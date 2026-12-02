Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234125;
	b=agNnlYxXq91DgPnfCb+ueP6OM05kKFNnMQZHconuFYjwpqumFLto0WGTCJpWn4l9qdJt
	 sF3eHtav7hCNl6taYzp2cyT3F8bzg6bx/r2E1O4s1EjdgAqNdTQmCjeSYvp6Gdu/6MVF6
	 nFVIarq8r9LerVDKMfkibSChu5WWnqYJOM9eXRmLhnXUMDTeeuFvf+CQvQQRPVJzj2OUM
	 04AKb0GVPxK853pp4ur7rsLi1JXRhyfbSnyMje7I6gCZYggBHNPtT6PL4gXYH/3aiGyIg
	 Q23KYQkuZ7YnZ7v3XIkSL7baZSzTHdv5P4YtvCkVNwaJoBrMiYYrDM/jvpOgwRmsPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
	b=qGAZtIRPwsnq4iFw3H4NpJZz9uAArRNypNv3CXKyRmwdFwVyBIyX75fr4VIjuDmFN0Zk
	 RIyGUDmoQc/WN5pGnJHi5LBvT2B7Yq3aY62/s56D5Igs/oIBqm5NHzW3YY2EbU6I0UOaw
	 s48WFNxMklAK6WSIKkNy0nejX2tF5Ks2o2mXMlyLpTlk9XAmHC3DvdrOnfDRYS2OkRhdQ
	 FMgs5av+9LkLa10I0g5aj6FxsnSI1zRVAN8h8qL3iuvuMgjzGQnlJJnx65ReRgcHBCxlU
	 LSkk4kDU4zvKUabu288YQ/4g+PtkXc48uKcYEPzW/Mo5stn/9UnVRDzJfeOT1IwSkNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4987E606A33C
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 17:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4987E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5979078f8f.2
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 09:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234124; x=1796838924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=G7XbM4F8xKXbcBBqy/J/V3uMAjl48/fAW3swAoflcS8O55Xy8ya5eg7+fYE3m6rOd7
         4atpByzLv7DmrjhVdrmRHXaT/0eLGkdFfUqq3dK6ubkaJrqRsAWtEXi7lCZwAsYSIfcb
         x1FpQU/JqeqCYpkk8HNai3MZlgyCQLD+vBDgvvrn4HuNexD1GEu1joS3HwRoP7g7c1lW
         Mgl5Utpb3EgFLYxwZ5MXg9TI8jh2zXIqAsmPb7mCzb+5QoNKuvd01Bkhstr0LI/AOBKp
         iQ77tYUWgA0fhLgekO7zY3WMFiPRUhxVpUdpGWo08tKNWqkj4/83V26PPgH/bEkP+V6A
         mpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234124; x=1796838924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=yplT9Z2i2kfwVvCa6lNtklmNrCg9DMbD0svVamPZLOsySeYt/US7xJnsie8XA9Umgn
         X6rh7Brum/0jXYKb6c178xLne5FdtetGXb+zlz49B7752mcmHIn01zJTj2rrXI/8nRwE
         TBM1+aTnTfVgiCtmahSqMT2dGYL8t+5GDhClyc0/oRMQUSltBPfLTViqxzabmXIN/tcs
         3p4N27ZZBE7kZrxgf8gsD/qbAepzpWRWSIO5cI14EVlM3+3A/yQn4txIML9MJ7UgAhLk
         B/lolbLMuiqLH5iF9tqL3sMYFG8iHSX4QqGgJuttM0EMXnWHlOyFaSEm6+h+rDJBjcJ4
         lNCA==
X-Forwarded-Encrypted: i=1; AL+hErGZKEgCZrSh9v82ihL24uvV/2o/OEqUetvGgaU5Ntqerv755JtyQj/nL7p7kaaE8eOUCYr4mpWyLFt8eWXB8mqT@vger.kernel.org
X-Gm-Message-State: APuU4Z8K540UM3WJQjmE3zimkg553XcjOEyZj+sAX1o6+vHwPSpiJjZM
	XZFPdbNzhO9brMFv5qjlj/0sYNc9/zogU6qsHJgvKb9DY1QnnJ+0t96d
X-Gm-Gg: AZFdTZdtnusMYYRZY3E3r58knreu4qU4K5FliD1AHeR1fgz+yiup+mnR0rijoz5LfpL
	QbnUS0wNDXNjIEKRaHBTPEwh18D+MGr6euxb5BCDtSNcYdG8h1OjSqkigUGYtjTvHKse4fRuzbc
	UmoTFESqvurcVSk09foNMPl42yLf74IiBzGqakVVkrvwIxb1ikOUJf6SrccDMgRh8C+0v367xKm
	4QM8Uj9Ty+fyZzKNQbBavV/3RhYiWcbu7kocVvgGmr4zVYWPUoasfM7S3CjZ7WShYwjl/i+wt4e
	CsJmv9Gv820cE5LmCrMOsQMzAqFAH9YppIsKA6EjMmQHN9AowfcFytUC4vPpK43eqqWx7F20Xn7
	9SS/R5QCn9yl+GSFhaciEUDm5eJAXcluCQJEjq+zdabWLlrPGy4emfpTYPDVxyyXMouH7jAewrv
	B6FdEA7EHyucKTkQGLrIEfr7nui2V1grp+EON54HwVxdp0yv1H5IpW82Uak7ttg9UzTbkLD2QBB
	rYMAkvUQSFFE+Op4Il2qNaS2WRb+R+8qDYnQiEuGN/l3U5NKDDALtwb0ErH71BWxEDBDWDsUkuT
	KeEFBFR9yyE41uR2qPkpkulerVWukrripkdpapYtG8Bdx8YrflCfbyyXEnOoZ0nhIkJGdUvXreg
	Wr6FYmDRC0A==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr76337620f8f.45.1796234123552;
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm137461f8f.41.2026.12.02.09.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Date: Wed, 2 Dec 2026 17:55:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202175521.7e07b477@pumpkin>
In-Reply-To: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
	<20261202123552.32c99eef@pumpkin>
	<CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 11:53:43 -0500
James Houghton <jthoughton@google.com> wrote:

> On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed,  2 Dec 2026 02:39:18 +0000
> > James Houghton <jthoughton@google.com> wrote:
> > =20
> > > With masked user access (x86-64 and powerpc), mask_user_address() and
> > > masked_user_*_access_begin() take the place of access_ok(), so the
> > > NULL current->mm check that the previous patch added to access_ok()
> > > doesn't cover these paths. =20
> >
> > Ugg...
> > This adds a conditional branch to hot code paths that are pretty much
> > carefully arranged to not contain one.
> >
> > The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> > than others).
> > (The same is true for the previous patch.)
> >
> > Adding tests to the unusual call paths is one thing, but not to the
> > normal paths which always run in the context of a system call for a
> > normal user process. =20
>=20
> Thanks David, yeah I think I'll put the checks back into the copying
> routines and leave them out of access_ok() and the masking routines.
> Christophe and Dave had similar concerns[1].
>=20
> The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
> measured it[2]. Let me know if those results concern you.

Try one of the architectures where it ends up being a real call.
IIRC x86 manages to use an undefined instruction and then do all
the work out of line in the trap handler.
The issue with a real call is that it reduces the number of registers
the compiler has for the enclosing function.

David

=20
>=20
> Thanks for the feedback!
>=20
> [1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@inte=
l.com/
> [2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBi=
D4-AcysFkw@mail.gmail.com/

