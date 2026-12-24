Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140667;
	b=wBxEoJm9tYNrM/mN0oWo1PkrSyEOM6Zi4rFFiniJjG330icpDjWF8oYXb1kK0yNtxRwh
	 un6P0+I5vfwhQW4GpXeViNldS9JzlituDbJSZVy2LI0Vh+wvSfZQOQhR46Zu2rxs9oqcq
	 CmGydbQMsBb4X9lk98vH9br+BHszuY5pA8YjRMNSUOcdpuPwOXRU1vdZi8bfbMzVPErx9
	 xIOUsbjM7yBhAnuiGU6aHtnE7Fj8n1NSYFA+CIi8BsP9SmxOPV3FwrjTG9KfYjEJ2C+L7
	 kFwyoamCD1Y3/aIi8K+ZYT+7Pp3sCJCLSjplfCB+5WwPPOZYBarWTHOlmkvbc91HYSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bJZmuODnXa1/yfHmBDVoLPHI9aexkrNwLOWDHkPkQl8=;
	b=MGCnQrBCWoDO5fg5qcIDZzb+S9b+palz1Sj+9pgNQwx7fsQ2q4U2O47op7trAhzTC/M6
	 1op5+7zkNNM1JODGlJGqG3wJNa6/wWwZYzs2BZ/5W6OLVEHWeXelGG+l34bBANu++w7OY
	 vjXpa9yXwwfZ8fwUezMR+XKPgLd91+A1tzDYB+rRSe3ZEDJqo0+YdQi+ovLi7exY3VHjL
	 W+snZAvQa0SGgwEZ2jOqjrkZfF+PLArcp1uu0UNV0jqyYwI7g64OvuTN75P4i/IsSJkl0
	 TGpwOoTGRwWwfaEiU44EZSg+x8F1RJxg2xav1WISZ6I81cEs3YgLPqQB9Reh5kpH8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+fL77Nz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32350606A321
	for <linux-perf-users@vger.kernel.org>; Thu, 24 Dec 2026 19:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e+fL77Nz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76021F000D9;
	Thu, 24 Dec 2026 19:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798140666;
	bh=bJZmuODnXa1/yfHmBDVoLPHI9aexkrNwLOWDHkPkQl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e+fL77NzxOwIiox7Wt7ddfU3G2hHOGUzi2rDuosOl6c96bTL96xKt54huHCun8M8v
	 4xZDc3gB5fgiKsecyfGRQp3p53YLilBzEB+yuylsolyl+3/jtiEGZKYHGW6ejemFhJ
	 cRXPFhc0iPQg6iGwqcqvktkL1HTJlWzdJwB68KRb+WBZa83jpvmUWp30rx+IY4feWc
	 BS2QMvUw+M1z8LjezdnCpTa2sJhJJsSeJCEr0HvMwMPP1SuAlbukb41mzbD4gSs85F
	 8orcmULsipf1jet8l15zfCq6lGK6hEd6qA1hcXl8ns9rEkn31dPwOoa6bZ63AJr7ax
	 BccRCy9tlVlqw==
Message-ID: <sashiko-outbox-287657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/33] MIPS: add PREEMPT_RT support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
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
Date: Thu, 24 Dec 2026 19:31:06 +0000

Sashiko has finished reviewing this 33-patch series:

- Patches 1-7, 10-14, 16, 18, 20, 21, 23, 26, 27, 29, 30, and 32: no
  issues found.
- Patch 8 ("MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock"): 1
  potential issue (1 Low)
- Patch 9 ("MIPS: lantiq: irq: fix trigger type handling of exte..."): 1
  potential issue (1 Medium)
- Patch 15 ("MIPS: send the ptrace FCSR SIGFPE on return to user..."): 3
  potential issues (3 Medium)
- Patch 17 ("MIPS: mm: tlb-r4k: do not allocate memory for TLB un..."):
  1 potential issue (1 Medium)
- Patch 19 ("MIPS: cacheinfo: Use the CPU passed to the cacheinfo..."):
  1 potential issue (1 Low)
- Patch 22 ("MIPS: SNI: fix the ISA cascade interrupts with force..."):
  3 potential issues (1 High, 2 Medium)
- Patch 24 ("MIPS: SGI-IP32: mark the CRIME error interrupts IRQF..."):
  1 potential issue (1 Low)
- Patch 25 ("MIPS: Loongson2EF: mark the bonito dma_timeout inter..."):
  2 potential issues (2 Low)
- Patch 28 ("MIPS: KVM: free GPA page tables with free_page()"): 1
  potential issue (1 Low)
- Patch 31 ("MIPS: KVM: allocate the wired guest TLB array at vCP..."):
  2 potential issues (2 Low)
- Patch 33 ("MIPS: Allow to enable PREEMPT_RT"): 3 potential issues (1
  High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 8, 9, 15,
17, 19, 22, 24, 25, 28, 31, and 33.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rt-mips-pr=
eempt-rt-v2-0-be8ce9341ef3@bootlin.com
