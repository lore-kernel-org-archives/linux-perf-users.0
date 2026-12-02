Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184427;
	b=gqmf5wOfzHW1ZkNp1iA7hlothP1JfEKpuDn6ilNEYJrNQtygQLMXD6WFbP+noxpKHhgR
	 oD1IzrTyb8JhGUgwyuS0VNendsz3nnYnOYo6V19IFB4CNC78rxZGKXp/cN4SbxSyg4tWU
	 KX7cRwek96vN1+2g343oJWtZXpH4b5Vpm/UGWDCk1XTAKeaRk852gfVb0Df/oGeZ5mcNu
	 BXKPVXgnXGbK+ZK3HqlLQg48y9aaSrbnhLfOs/pTEoTt32dms36/a1fhZ2RyG/KFE0rbL
	 d7Rp3KJOMp0eBIXNuw5ZWcTDxKAAzKH+tWBah17Th/IyYNhq9QMyyyjAPuzAH4yJiOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=uSTBcWXJ5mAl2zUAedHw4Uz0WbNEbjns8qr8SkatSp2fI1LrGZW1VjYhypx+6O1Zbge9
	 Cpi3kWtxvm2jxK58gJmf0VC+1VHpvNrTUth0giUmtdumi0MZai13mFnu4K56UjybKINRS
	 8EwfztLb5QB+pFCJ/Z78sMbMP0Y7Q5AZL5mOk0SQ4qs/D94zwZUaF4QVMlIk1IxbbWQHr
	 ehZokGQIJLlO6OlPxs1TS099WdaKicHKFrr6SWoyrcDzuIJECH5AXvdQxTFU/kSnOviQH
	 lDMobr54o0ZRQpFdel79EZMOQ/jazaNbs8oUuwmT/J27GXqP5voaL82Imt4A9YuAJQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E65606A32D
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E65606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2378765b3a.3
        for <linux-perf-users@vger.kernel.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XHjqw7LS97Jf6ow0mBEQacQDjPFfNoOCJ1DEpKaIWdZbjptrkLaKjWCTLMQRA6Jiqs
         GvhGHMRibNLz1l0tN7yeme5B8HFYdRuK+jl2EbPwbrz/9ighFcY6vD3UJJbsrBpFy5Xj
         JYGb99XVJs5sWaN9K/4NLt7RPuZlvBRyo+6jrJ6NzWDnxCdqx1DG9hAeASSv1Aay/KRa
         mIxOkOb/fOjTSDgn05YvOJoyN7aaNAyBTysiP66wOY1biU/D2c8lPSMygyxYmKQzWDEK
         kFrwoTILFkjwzLVCdNaDLPKOyyQjBh7JC0HjxQHHb3qwz/eO/ZWm1rD5Li7BlrS4z6pE
         ngtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=bMyxiMLlyTu4AaZDSSyPK2SlUOo7WBZn6PFgw3uj1E9K0wba9Rc8Ob0K0koQ54x5bZ
         euJ14TPGRuYSUpfrPE7JUxeIiOJEOcacKb8s5e7z220hFc1kABdsDQ8O4fkY9Ca4Mq3y
         ZMCKchqCPKZG70wp9ttMwv0sTnosIE8yOd2170OVynG1sWUPNLqQLV9QfOhUb3BGKMQk
         BCedIHeEXABeS3+V8LATbupxHDN3q+Vp4RUWCzlWJ3XgPgvSHUtXbhBs+NPTU0Q8GzGP
         +JyDJNDHqOOYcyn7JGm3gM9H6b5cS59/H2IjbawpA4Gv39eFi+gPjffgJAz7XM9fsnZp
         i+ew==
X-Forwarded-Encrypted: i=1; AL+hErHfyUNhivW+dfTYVgrgk2s1xTPJ3YkW7V4tvON4RoVB8E9Fmc+DUbLVDlpP5Q0f+O9oqknEfI0KlEIwI085tE8D@vger.kernel.org
X-Gm-Message-State: APuU4Z+mH6T37oKdUg9oBhIFhUQlh3TH58l6BsA4QsTqud5QgSU8mGGl
	de5LU+CuQUH9E2xwFCWA5gNHfQ+JaABOZ8Et06Bye+P9GJeRZcZdyMCN
X-Gm-Gg: AZFdTZfQfbEBMXGp+1djeHb/i8WFjvNCbK2MSBn+kjVfFuy+yfz5/wYUoFNimv3uZTB
	hcLclsy8GiId/5/Ykrb6cCDj2J57CXLEiaafJY9KzoW3XFUSZkmuPIUmHSqMTuI6NVu6ahu8BwO
	WJVI8oxjUxFo5GdTBgSBR+gEIsO2xfB/Ujvd/H+4LELm63cqoDhEXrFeTBwsakgg0U+dHLWnyfR
	/LMFD868jmr5dJBkaxMhpmdSK9/4dqub3yBCQYXcCt+EagH0qfa3H8G2X/lJbA3Oe/qDfAA6bJ7
	GLzsMugGCFp9KnghVDllNvRYbkxgkv9fSb0i1ZmHmLXfaUFZe6uujUnA2SiS8fVO0KHyEXxG8vQ
	G7Hso8UwXBqnQbAaLomPY6QskqqQajQjDD7LHRZGfQxpkJhHjJNsl6Sr0W8A9J+CeaDz0IYKpdw
	jYzkjlykL0g5006+STpnRqDohGdzvepa6APYrqFr9ViraNiR7iVw57jA5mMr0MvQPEysqTKrFaN
	wK41fojgST3+W/gBIngn9F4eSerb0DMp9RumbTVsDszjEpmucSmZuHfVSWsTwHEFcyCBvNDdWTA
	PNyM9IWwQAqKrfwNyWpaEgFhC/ik0h1jEe/kxMeRPbjuLGmyRGiMWeG7on/8pfgdm4lF5ifdeIn
	jCArfUiYBBzTOTAi56BRuKM0MjXztS7QjXRuUt/ctsO7y8AxMb/rAIXE=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr
