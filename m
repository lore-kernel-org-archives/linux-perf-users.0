Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504319;
	b=NmZl1UIomGjQKH9StSEvwzq1uJq73ZwP2+pxVmDA4jRD33O1JXkEKsNc/6A/5QCgqFMm
	 W9/XruP8KyAj6Y1TmehTkGXnqTlXWDVKIU+8rXQt4ZItm+etInSpxXDrO/xxCIVdZsoiM
	 GDj1ExTrYNr+E0SEBY9trTnhpPJqWXJqXE+aFMo8aD0JK3wTBUAkrdutM8b3jKeJ7+7eW
	 Ev4rQRGzuuLPXtHyfiqhuHL8FEq0iL12PR6hdtjP/FykC8OUdHf5GD3PebRkWAtZBwSCZ
	 hTupktu3mIEIo+DKLJ5I/z3+iuNvrZ4KX6wVrA6vG3QNhO5EJz77Ux7zbeAspAtMF8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504319;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=WcoVsNNYNE3l69VQk657dlUgBLSWf45R7quiVkoNfKs=;
	b=0JH3SwRoYZ93mYEQgwcpBPt6MKu8TtfQCdr5Yo9YQOi+1CF5Qz9oGxpt1WM18muOmnwq
	 YxUUCdm9lfZfiG7AEZmw9R73riPt3/3XrDzPd3zBnx9Ink/TUT4s9sH5oJ6Je21HQHMvF
	 jDYOOFIIAeV7elocOTHeS10JYjgsEMCVWpqL30YkCnjy76B3o5ZWvvAqOaWZjuGBrMkcR
	 wPqXIOA2I/Ze+pj+j35GFQU8OmbiRY5m+2Iee442PNdr2orwZAWFAlv2GTRYcKCwKrpd5
	 ZRSdoHOyVFEJ1Ee+qNzR0hQXxzDUGjUb5b6l8E0VddrYbuxyl7vayuDivFsScgYh5Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=a+TQgcXo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1A313606A32D;
	Thu, 17 Dec 2026 10:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A313606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=a+TQgcXo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BFF7E1476;
	Thu, 17 Dec 2026 02:45:15 -0800 (PST)
Received: from J2N7QTR9R3.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 09F0B3F628;
	Thu, 17 Dec 2026 02:45:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797504318; bh=EYrzFhwfU7hKD6DTbrYAr8B+7se6m/E74fCNmGZfUZs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=a+TQgcXoFtEUdJBFuNlETfaXymIf4btTiXl8OO/grdkKfIrydjp8LJEDZQo88+3dC
	 qCHgGr487sCejGqjjhff9NVPEXSB+rdWoRSDwXay7E5Rraubtl0aLG3z0xxL+3Fl/p
	 8SqYmVWio5Yld1K1jKLI2HL3C3PDwYNDbIIm+INg=
Date: Thu, 17 Dec 2026 10:45:14 +0000
From: Mark Rutland <mark.rutland@arm.com>
To: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com, will@kernel.org,
	linux-perf-users@vger.kernel.org, peterz@infradead.org,
	jolsa@kernel.org, rostedt@goodmis.org
Subject: Re: [PATCH bpf-next v4 1/3] arm64: perf: Don't report the caller
 twice in caller-regs callchains
Message-ID: <ayO9Omtev599-DMo@J2N7QTR9R3.cambridge.arm.com>
References: <20261214202049.2647021-1-andrii@kernel.org>
 <20261214202049.2647021-2-andrii@kernel.org>
 <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayOyoVZ84G3a5rp-@J2N7QTR9R3.cambridge.arm.com>

On Thu, Dec 17, 2026 at 10:00:05AM +0000, Mark Rutland wrote:
> On Mon, Dec 14, 2026 at 12:20:47PM -0800, Andrii Nakryiko wrote:
> > perf_arch_fetch_caller_regs() sets regs->pc to the return address of
> > the function it is used in (CALLER_ADDR0) and points regs->regs[29] at
> > that function's own frame record, whose saved LR is that same return
> > address.
> 
> Why does perf_arch_fetch_caller_regs() do that?
> 
> Compare with kunwind_init_from_caller(), which does:
> 
> | /*
> |  * Start an unwind from a caller.
> |  *
> |  * The unwind will begin at the caller of whichever function this is inlined
> |  * into.
> |  *
> |  * The function which invokes this must be noinline.
> |  */
> | static __always_inline void
> | kunwind_init_from_caller(struct kunwind_state *state)
> | {
> |         kunwind_init(state, current);
> | 
> |         state->common.fp = (unsigned long)__builtin_frame_address(1);
> |         state->common.pc = (unsigned long)__builtin_return_address(0);
> |         state->source = KUNWIND_SOURCE_CALLER;
> | }
> 
> Note the use of __builtin_frame_address(1) to get the function's caller. Note
> also that doesn't create a synthetic pt_regs. We spent quite a while
> deliberately removing synthetic instances of struct pt_regs (e.g. removing the
> kretprobes trampoline), so adding a new instance with
> perf_arch_fetch_caller_regs() was a mistake.
> 
> From a scan I see that perf_arch_fetch_caller_regs() doesn't set regs->lr at
> all, and it's relying on the current unwind behaviour where we skip the LR.
> 
> > The arm64 unwinder reports regs->pc and then unwinds from the
> > frame record at x29, so the caller shows up twice at the top of every
> > kernel callchain built from perf_fetch_caller_regs(): tracepoint
> > events, software events emitted by __perf_sw_event_sched()
> > (context-switches, cgroup-switches, cpu-migrations), and
> > bpf_get_stack() and bpf_get_stackid() in tracepoint, raw tracepoint,
> > tp_btf and fentry/fexit programs. E.g., for a tracepoint program
> > attached to sched_process_fork:
> > 
> >   __traceiter_sched_process_fork+0x44
> >   __traceiter_sched_process_fork+0x44
> >   kernel_clone+0x250

Looking at this again, given that arm64's unwinder skips the LR (and
given that perf_arch_fetch_caller_regs() doesn't even sample an LR), the
only way this can happen is if the caller of
perf_arch_fetch_caller_regs() is passing an inconsistent value for the
'ip' argument.

Looking around, I see one callchain:

	__perf_sw_event_sched() {
		...
		perf_fetch_caller_regs(regs) {
			...
			perf_arch_fetch_caller_regs(regs, CALLER_ADDR0);
			...
		}
		...
	}

In that chain, perf_fetch_caller_regs() is just 'inline' rather that
'__always_inline' or 'noinline', so there's no guarantee as to whether
the compiler will inline or outline that function. Consequently there's
no guarantee which function CALLER_ADDR0 will point into, etc.

To give this any chance of working, I think we have to make
perf_fetch_caller_regs() __always_inline, do the same for
perf_arch_fetch_caller_regs(), and leave it to
perf_arch_fetch_caller_regs() to sample the caller IP.

That's what we do for kunwind_init_from_caller() already.

Can you give that a go, and see if you get a consistent trace?

Mark.
