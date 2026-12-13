Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204414;
	b=B0IUFb0E+PeSOFVuA+tcVnJx3ZED9bk4djpeQeUAyHz2MN5qtBG+QctZLvU5cYnE6iR3
	 NKwC3c0qVdK8/sKp8p1c9PwOlQURpMkopsgvVIKfki2QC+DkX4gX2MWR4/tO4wqKmJquk
	 fMzRnmlaNKmDMI2vl3cUiqBGLnf4lgM6Fwr3hrWA7s2dQrswLGGZut4cufs/yM70pYmSX
	 Jq31cAdxU0D+lbT8j+K+z/y3vvSWvyztkqcr1eKRwv8sIR5164GTlF1htZ/sEF79dMCMv
	 nASea0HVij5M8KzrUT1msLOjEr849TT5ZPX/H3156/6DKUZJLqVF1bLdL/g+CBxNh2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204414;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+yu2E/dk0NHgmmD0khUng/i7SImjS582qvjGJ5ri4bQ=;
	b=SeMcjx1T4SkXZYkOsWdu2R5Xt5W59zyfYm8lTmy1D7IwO1FH3zhnycc0EkOmA+q0moFK
	 y9blvAD+qG3H5B/Rmn4GwaIWRzAPhKN/4TK9omEl4c1I/japQGZShwsYWOSNyMF7QWCtI
	 C8sySy9X8UqD32QWCC7kCH3Z02yMaNHs+5KCoFAWQGnF5mPfcujgsBt+Z/OkaheJyBdvG
	 u9sR64Bcd70u05AojtD7Jl4HED25YP3S+T1UtRjaAIx7uAzSk+xFAVfbcinZr66orZ8Fi
	 1KrZbWYM9+8WeElzq7rtMJTbJ/XFdnsO24D3zq9vWllYt4Do+9k45VtvIVQwKJXCh0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Euzblyhg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD640606A31D;
	Sun, 13 Dec 2026 23:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Euzblyhg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C00D51F00936;
	Sun, 13 Dec 2026 23:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204414;
	bh=+yu2E/dk0NHgmmD0khUng/i7SImjS582qvjGJ5ri4bQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EuzblyhgxDaO+gQZU4X3h/Au/EpCq2DUXxZ9tJob0HruJwVE2wzZno6FmNu62I3vW
	 +R9QF2bfH1RAlhaLgJCLO+MNS/UYZm9JmWb0si8sQ2ff4aeQ5WCSmBcuuTSbmGDNWf
	 f0rKQDIzFUYw1vc+zHsCVcqoxCn5xQ/rXEpGY242jlEaIzt6q7HqrG/5NVDp0UV/AO
	 H/xZ3aoleMxzo1dnwJyzHT/7XiissRxhlfPPuPNu1YsNfg190PDsM4R8LNlpsF4kRH
	 kAt0xjXtpcTuFsS2AXkbuDT4XEPTRCvVSzTWD3+eiVc2Nn9cT8LPnMs76INgHKvSFE
	 Ue/Np1G8SqHuA==
Date: Sun, 13 Dec 2026 15:26:51 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Tabby <nyanpasu256@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: Fwd: Inaccurate unwinding/symbol resolution in `perf
 report/script`?
Message-ID: <ax8pu90R-gKlIFhX@google.com>
References: <CAL57YxZDQFH4cuv+dRbWwN5rv9K-45XbaznSQTQd9xBZLP9Dew@mail.gmail.com>
 <CAL57YxZ5eVuKC6u0uRN96vx7Hr6Pa+2HgE2mLoj4H087ARoOEQ@mail.gmail.com>
 <axPJa1vWTn0MDFPd@google.com>
 <CAL57YxYkFtsW7adC3WSi5pfLz2FWmsHH4newpmdQ5O-=hwbB9Q@mail.gmail.com>
 <axkBxY4hKwrm6-TQ@google.com>
 <CAL57YxYsV+23Fw6vOZ+XXWv34z0c_pgqwGO4x4KD5V41Ma6KPQ@mail.gmail.com>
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
In-Reply-To: <CAL57YxYsV+23Fw6vOZ+XXWv34z0c_pgqwGO4x4KD5V41Ma6KPQ@mail.gmail.com>

On Wed, Dec 09, 2026 at 02:42:54PM -0800, Tabby wrote:
> On Tue, Dec 8, 2026 at 11:22 PM Namhyung Kim <namhyung@kernel.org> wrote:
> > I'm just curious why frame-based callchains which are already in the
> > samples are different when you use Samply.  The inlined entries are
> > added by perf report/script using binary's DWARF data.  But other
> > entries should be identical.
> >
> > Can you run perf script with --no-inline option?
> >
> > Thanks,
> > Namhyung
> 
> Hmm for simplicity I'll just paste the `perf script` text output for
> the `sched:sched_switch` sample (others probably have different
> properties):
> 
> (... kernel frames)
> ffffffff8240012f entry_SYSCALL_64_after_hwframe+0x76 ([kernel.kallsyms])
>    7fee6d511730 __poll+0x90 (/usr/lib/libc.so.6)
>    7fee6d8f1da2 [unknown] (/usr/lib/libncursesw.so.6.6)
>    7fee6d8f2a9f wgetch+0x3f (/usr/lib/libncursesw.so.6.6)
>    55d48a475934 ScreenManager_run+0x264 (/usr/bin/htop)
>    55d48a45dada CommandLine_run+0xa4a (/usr/bin/htop)
>    7fee6d427781 __libc_start_call_main+0x81 (/usr/lib/libc.so.6)
>    7fee6d4278b9 __libc_start_main@@GLIBC_2.34+0x89 (/usr/lib/libc.so.6)
>    55d48a453075 _start+0x25 (/usr/bin/htop)
> 
> - _start -> __libc_start_main@@GLIBC_2.34 -> __libc_start_call_main is
> unchanged. I suspect a system update added the symbol versioning?
> 
> - CommandLine_run -> ScreenManager_run no longer has stray inlined
> frames in between (but this is just because perf no longer outputs
> them?)
> 
> - wgetch -> [unknown] -> __poll is still retained, missing nc_wgetch
> and similar (in libncursesw.so).
> 
> wgetch+0x3f is the return address from calling _nc_wgetch, but the
> next frame is [unknown]:
>    0x00007f536761ea9a <+58>:    call   0x7f536761dbc0 <_nc_wgetch>
>    0x00007f536761ea9f <+63>:    cmp    $0xffffffff,%eax

Hmm.. I suspect it doesn't use the return address properly.  The return
address points to the next instruction.  For inlining, it should use the
address minus 1.

> 
> ----
> 
> I just tried `samply import` and Firefox Profiler, took a closer look
> at the "Call Tree" tab instead of "Stack Chart", and found that Samply
> resolves not only symbols, but *filenames* (eg.
> `/usr/src/debug/ncurses/ncurses/ncurses/../ncurses/./base/lib_getch.c`,
> including the rather messy path operators). I'm not sure how it
> achieves this.

You can use `perf script -F +srcline`.

> 
> ----
> 
> How does gdb resolve the tricky part of the stack?

gdb uses DWARF to unwind the callstack so it's a completely different
way.  You can use `perf record --call-graph dwarf` to enable DWARF
unwinding.

> 
> #2  __GI___poll (fds=fds@entry=0x7fff704df1f0, nfds=1,
> timeout=timeout@entry=1000) at ../sysdeps/unix/sysv/linux/poll.c:29
> #3  0x00007f536764d366 in poll (__fds=0x7fff704df1f0,
> __nfds=<optimized out>, __timeout=1000, __fds=<optimized out>,
> __nfds=<optimized out>, __timeout=<optimized out>) at
> /usr/include/bits/poll2.h:44
> #4  _nc_timed_wait (sp=0x55dd948a31f0, mode=3, milliseconds=1000,
> timeleft=0x0) at ../ncurses/./tty/lib_twait.c:276
> #5  0x00007f536761dda2 in check_mouse_activity (sp=0x55dd948a31f0,
> delay=<optimized out>) at ../ncurses/./base/lib_getch.c:171
> #6  _nc_wgetch (win=0x55dd9492a6f0,
> result=result@entry=0x7fff704df354, use_meta=1) at
> ../ncurses/./base/lib_getch.c:510
> #7  0x00007f536761ea9f in wgetch (win=0x55dd9492a6f0) at
> ../ncurses/./base/lib_getch.c:670
> 
> - gdb resolves source files properly.
> 
> - gdb only prints instruction addresses for wgetch,
> check_mouse_activity, and poll. In reality, the stack frames were
> created by _nc_wgetch (with inlined check_mouse_activity) and
> _nc_timed wait (with inlined poll), as typing `disas` on the inner
> frames returns the outer frames.
> 
>   - poll is a wrapper function defined in poll2.h, which invokes
> __glibc_fortify(poll, ...). gdb says the next frame is __GI___poll
> with source code __poll.
> 
> - Samply resolves _nc_wgetch and the inlined check_mouse_activity, but
> only resolves a `poll` frame even though it was inlined into
> _nc_timed_wait.
> 
> - There are two compiled functions (and likely stack frames) between
> wgetch and __poll: _nc_wgetch and _nc_timed_wait. `perf script` only
> shows one [unknown].
> 
> Do I have any conclusions? Not really.

I think we can try the retaddr - 1 for inlining.  Can you please test
the below patch on top of the perf-tools-next?

Thanks,
Namhyung

---
diff --git a/tools/perf/util/machine.c b/tools/perf/util/machine.c
index 25a80a2e721a0741..46b7caf1d2af2aa0 100644
--- a/tools/perf/util/machine.c
+++ b/tools/perf/util/machine.c
@@ -2215,7 +2215,7 @@ static int append_inlines(struct callchain_cursor *cursor, struct map_symbol *ms
        if (!symbol_conf.inline_name || !map || !sym)
                return ret;
 
-       addr = map__dso_map_ip(map, ip);
+       addr = map__dso_map_ip(map, ip - 1);
        addr = map__rip_2objdump(map, addr);
        dso = map__dso(map);
 

