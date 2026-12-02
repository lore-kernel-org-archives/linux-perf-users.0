Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233532;
	b=rxKqUsxeKb46goSPca+Z8HBtdxKKfWzZobc61pkfHRI0UwTdSt2i1Xf51L2/6EWt+p+O
	 zlYS7ksubnj2X/ufcvBrXPkKDFkbG3DqKqh9ucqb+QM/vyeP5kZVLatpQfAQ9g2vuiF4/
	 yyCqgJefqvKWit5lPnYMyL1U+ZPxg5mK+b4kbEmWgsKWkYL+urwhSTv7NAdY2tf1osx1F
	 8xincVNPvh8qzBOD4YjU+es0eYCEqp9kwOhVNA0enrq7IKVWNfAiG8xAQnOpLpUbxC2kA
	 VGtHbXx2okrrdf3Q9nyy8CT7fUokq0CltTAswAgL0elpUQTbnDR4MmbmWV32D/JjKQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
	b=CBvxzX5Jc3E020M5yQGK27h7Vu9cIbJ9Aec6zMFWlfIqTUoPlEu6prIPQWFed+UxV4PP
	 +bJXc3B1RSlzaZ38/k9mkisgqZY6WKqjv4VZ6/JrABDZkxSZYim/vReBRLWygMXtKnZnv
	 lRKIoqQeF10JxVpZCepPSdVlJbZqvsQzJv7bq1Gr5rmBDWErd/P4ylWRPx6C+B1Lita7E
	 rUnFckoJQt34g9O8f9W2+PQimfVFEY9SQsTLGOKlLmc6y7/WYivUI7758mhGI0XiS3Ao6
	 YAemAG4nZVvPa6n6LmS2qFSaE2siZyVGN0ibLeVVb0R8Rr59LZObhgTmUHq96OC+fag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7BaYnKR;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D13F3606A335
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 17:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D13F3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7BaYnKR
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso136138445e9.1
        for <linux-perf-users@vger.kernel.org>; Wed, 02 Dec 2026 09:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233530; x=1796838330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=o7BaYnKRZZ72fVSyIWGcPWaF4J6rloFtaDmVtUzJAyCBu+NZqdmb63FP5LnuTz+6cQ
         BDmOoTxZaMdRdUgf1X5QiXfNOE88W6GHKfzAnKaX/LXGo1zXgOSR64PVmu0D2I9eBL+Z
         ALnXm6GwWsUZ7DXy5hzPkG/I1X+EtpGXefLapSBQaRvKhSCY/z/Rba7zrWTKU1SbQ4Ix
         mMFDtJI2ujb0lCPBYUIXNz2PwGo3zGj6+VpELiHz3D3ae7jHJDevxTgFe/6gBxAbFl6s
         V2+4VVD3eC29uUKq0GRF3y+7v84dpO7PjYyprU3XyNpE7zoPu8K4ygDQxkZLC4vtM5u/
         v0SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233530; x=1796838330;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/HCnfct9IyxqDpBPd74+CXnE4R6N3C8fwGo026I2bCI=;
        b=mjJENoGcx7tZaDiJMB90Y7W6s8K9w0qUF7sk/S0ikrMlxgcrxJU3i6t41IWk5R09UM
         2wqooODAb6TN6gkzHigl09IMn5TNKyTOe9JGXwdBO7mynxOug3/5wmyMdiFJy2SApDqu
         WbIU7R3CaaIW+aXoYOiAjtk0fq8biif2YVeCqMX6JGq/Mz3F/Nv02Bg2BXHGuzUVWGyV
         ZpMeCYgtEeSZ12H+xT66gVFax7G4eW3Xs7JhMtSXNwdEuEMkjRuicg3C/g200Bg0218K
         m5v+m8vhhwLw/NiG5DQJh7Tcx8KTIOZJoYqK6TFrsr6DaF0BWRaYzvW22+AZtr0QTt6L
         EDzA==
X-Forwarded-Encrypted: i=1; AL+hErGzYh9mx6VcSls+B6y3sp92CELrxl/yp9GwRQeByLfE9SYbfElYYpMOy2p21ALl6gx6dwYlJ9fra6Sp4ul6M3uQ@vger.kernel.org
X-Gm-Message-State: APuU4Z/9MUEIEILADlQopwAbkd+MB0T5NtOB36VDBWJsbmTW8DxnFCPz
	QXwF5k4MK22TQkg0ijlDYK9GfyjYPAY8ZFQAhAN2mytHaeJkx3CR/FCP
X-Gm-Gg: AZFdTZf9xKqeDpd+ldTJzZH+GVBxMcuSjMY7vikDOu5c5lBPA+Pe4Y5iTHNiSye+dTf
	/pXkc46aCBNjH1QNAvIp+0+mYan8VPJGogbvmXKJWlBX+NCrNEiZFfNtAzzXCTBcSWk/5A29rQ+
	rpOFADSltG0zmAlSU2AVv1681WExLRrFO9SnCsahhwgx7Bae2ZRHXTn19lDGEGXqjwGqiVH7vXc
	sOH4UgOdVpu2BVci3CO0HGvasPHLxL3Xju+VNBseRwd5mXRK/ca9/1Rq4JLHWkcTLeDub4zMRWV
	auU+oV8sjKfBc6HbP+TByRzb5+82TMAk7TdDadS4Q/uu60PMNZEI1rycKjTw5+fxw7sXuXOpZjF
	msjMZZtthAawBpkB0nA7959aQ2fVJJIjXOpXdOmLmZOZl94Xo+l+kiTBzPkLgjp2kFyYG0xUa3o
	WxsEkgYu6F8CqIPw9wUjOv9RQThMgtjsI4w1p8yYpYU+AsfZGWzBTkbxuco+rJcQ5gpUhU8+gnQ
	vJflGfjyGRBd00o5/+bvDTU/tAtjllX+BEqsyns3Yg8/L6QOYV6eGkQgz0zXSY4iaYKneZ2ORWK
	KAfJwwudElXjXA9qqY0HjUsaBawnWwTywpjwsP5yrzaRXZHIyv6pbObW44Jgzxwd
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id 5b1f17b1804b1-4bb888284d7mr841005575e9.31.1796233530119;
        Wed, 02 Dec 2026 09:45:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0032c82sm4056485e9.1.2026.12.02.09.45.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:45:29 -0800 (PST)
Date: Wed, 2 Dec 2026 17:45:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
Message-ID: <20261202174528.6b8c9ee5@pumpkin>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-13-jthoughton@google.com>
	<aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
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

On Wed, 2 Dec 2026 17:10:38 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit=C2=A0:
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >=20
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather than
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >  =20
>=20
> Instead, shouldn't we try to get rid of this unchecked user accesses=20
> completely ? Linus started already to try and get rid of __get_user()=20
> and __put_user() completely. Shouldn't we continue in that direction ?

That and the abuse of those functions for accesses to 'dodgy' pointers
to kernel memory.
I think bpf does some, if the pointers are dodgy then what you read is
garbage and IMHO you shouldn't be doing it.
I think the problem is that it allows arbitrary code be added at random
places in the kernel - where nothing has checked that the types match
at all.

David

>=20
> Christophe
>=20

