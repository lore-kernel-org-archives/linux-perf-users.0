Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800968;
	b=FrnmaElQJTB2idoNQ2YNVEmRD+vJ57BuWhxsKMaFvUlCr3EeFaoYEKTjVc5qMS395QoQ
	 1P/YpslnmBMlPCwcK+jJZo87qTVr24qMpkdiC95uJkGUGPVdtY2zk9z6DellCOAQtijEE
	 UaXCRo3V3ZgIYVJ5VEwI7Sy1HFopB5VKDPJwOtcEO5Z6mxqvfcDqJAZf9kA1Lpnl86nn/
	 N9DLEGbhRAUn6tctfzX1c7sYlgnR5x/cxIkeO8ByALf02UD9n0dKBl1ZPcLxwrzk74UCa
	 t7zG4j969R9WfpEhrDxOFAZBNYWD8g8yPhemklNxX6NPkPc7nk6Z/ttY4/ffhGe0M+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800968;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ZTtyoaLkyuHXMWMMxSY62/x7jsmNShwEP1IgjD0hkck=;
	b=tyd6oBo9UEEslinFN0Q5RCW6lMnqq+agMUvrF2RzIB4X2e7JYrpFYBzQNouc01jUC0AQ
	 KZ5x5atRzOnZO9SnsTsrkZ2WnZ+zZQPdqz/DlzJU26bj8uVdskbW0NeliPiP32pTB41vE
	 fGkhPQhJFPmZHdptIvauMfRm2scgj5WuKr5kurOHJV27i5+Dpjs3lNXpoZQiAn1JQIi+g
	 4iSFNCU8SAr7zbMkj4MLpCcz6mY3jp/PG0/QctIiI9WWsNxENFLByhQqV421ZUSIXxD6Y
	 qXCa8jckFujI2iULCVKmtxJp59/OUij6OIcVnOzo9Mdr6FyNDTttOY9RRTbViLkZZIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuM1AYTh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297BA606A31D;
	Wed,  9 Dec 2026 07:22:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuM1AYTh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2058A1F00A06;
	Wed,  9 Dec 2026 07:22:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800967;
	bh=ZTtyoaLkyuHXMWMMxSY62/x7jsmNShwEP1IgjD0hkck=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HuM1AYThOlfUZPtPE32QUlhwdEx4mgm079AqObINfWVh87+qesY6VmSTybWvmpJ1P
	 i6AB6AgXWLgXRRPGyDW1wkeM/8ahTbaX1A6jpsTl5ZNgE65oTnYDc7C2fHB1wOpg8d
	 7ZuJ4+pa5tEIZLTeCbsgQKawIommcVZzD1bGD6s2ZnREBsVueMbCUemRn4d2RtmDAo
	 Rppcs+w713kdu/Iz/Mmmx2s8Ie8dXyGcrlfDfv6bjzObft7dLLuUS8dqSj0haDMEHi
	 Xa4cvh0n8K7pZTvvSlFxhFK5co2bZfByG0qqvJwoDcmWEfNfZdV3XW75kHaZtOaURA
	 TEghQvaHStSUA==
Date: Tue, 8 Dec 2026 23:22:45 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Tabby <nyanpasu256@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: Fwd: Inaccurate unwinding/symbol resolution in `perf
 report/script`?
Message-ID: <axkBxY4hKwrm6-TQ@google.com>
References: <CAL57YxZDQFH4cuv+dRbWwN5rv9K-45XbaznSQTQd9xBZLP9Dew@mail.gmail.com>
 <CAL57YxZ5eVuKC6u0uRN96vx7Hr6Pa+2HgE2mLoj4H087ARoOEQ@mail.gmail.com>
 <axPJa1vWTn0MDFPd@google.com>
 <CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com>

On Sun, Dec 06, 2026 at 02:41:48PM -0800, Tabby wrote:
> Not directly related, but `perf record --off-cpu -g` followed by `perf
> script` outputs indirect samples at time 2^64. These resolve *all*
> stack frames as [unknown] ([unknown]) (missing both symbol and
> object), including the same address as `55b121bb0075 _start+0x25
> (/usr/bin/htop)` which is resolved normally in all `cpu/cycles/P` and
> direct offcpu-time samples. I wonder if `perf script` won't resolve
> symbols at a timestamp the object has already been unloaded from
> memory.

Oh, thanks for the report.  Right, the off-CPU samples are generated at
the end of session and have timestamp of -1.

> 
> On Sat, Dec 5, 2026 at 12:21 AM Namhyung Kim <namhyung@kernel.org> wrote:
> > IIUC you used frame-pointer based callchains then debug info won't help
> > the unwinding itself (it's already done in the kernel) but perf may add
> > inlined functions in the middle using the debug info.
> >
> > I don't know what samply does but I guess it reads samples from the data
> > file.  Then it's strange it sees different call stacks.
> 
> I could look into Samply and perf report/script's stack resolution
> using a LLM (don't have the energy to do it by hand). Would you be
> able to make use of any findings (to justify the resources spent)?

I'm just curious why frame-based callchains which are already in the
samples are different when you use Samply.  The inlined entries are
added by perf report/script using binary's DWARF data.  But other
entries should be identical.

Can you run perf script with --no-inline option?

Thanks,
Namhyung

> 
> > >
> > > Kernel: 7.3.5-arch1-1 (64-bit)
> >
> > Can you please share your perf version as well?  Is it the same when you
> > run the latest version (in perf-tools-next)?
> 
> I'm currently running `perf version 7.3.7-1` after a system update,
> but I booted with kernel 7.3.5-1 and don't know what userspace I
> performed testing on..
> 
> I haven't really worked on perf-tools-next before. Looking at
> https://perfwiki.github.io/main/development/, cloning
> https://git.kernel.org/pub/scm/linux/kernel/git/perf/perf-tools-next.git,
> it seems the HEAD branch is master which is 6 months old. I'll be
> checking out perf-tools-next instead.
> 
> After installing `perf-tools-next` userspace on commit
> 0c5b14dd4501568d92fe5b61402f2f4b7089f35c (on top of kernel
> v7.3.7-arch1) and rebooting, I get somewhat different results:
> 
> - _start >__libc_start_main > call_init (inlined) >
> __libc_start_call_main (well this is one more function resolved than
> before)
> 
> -> CommandLine_run > Platform_done (inlined) > LibSensors_cleanup
> (inlined): The inlined stack frames do not exist in the source code
> text.
> 
> -> ScreenManager_run > wgetch > [unknown] > __poll > syscall_cancel >
> internal_syscall_cancel: The same unresolved stack frames.
