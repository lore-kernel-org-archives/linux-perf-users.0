Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798450881;
	b=pDpz68E52OH+STRMNlRH5zWfEa8y01JHSJNg0ei6XjH3UW2x+xX0La8VwRS/jdDB4+Lm
	 nZojG3YoiwY9wm/9VQrSZR52Tn+dy8124CVjDxrR2kOnjUmXwAXm9gn1fEEqYeisB3EXi
	 0I/aAE9EjADuMlHKAg0YwrHsEcJZSrcCK0KUC7GDKAgvPZhu7wAsf6qyZCHruyhn+LbSJ
	 lRCTYa5r/sY3Rso4ea9j27SGLNQr7phWfS5fBaz7CFN4hvEitOi4Fzz0zqpads2ZkzUSa
	 LSo9Aus4CXgIngqeS1z6NAzb2h5jV9F7PlEUwjJ6+XV9mY7XZDqHYS6VWpcRubQUn0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
	b=Mz+TPvfup6tFgzp2yzKEYeSfpKNVyOrAUAvOSw/MCreweV39GYL8DugRpEKqh+HFt9Sf
	 TWH8omSUK79NUoIBCOTFO6Uw+pXZ2yOajtClUQSyutRKpjJL3FXL3nrTwfipODIzR+T+e
	 /aPiUGCc1zMDbo7JDcdqau0WhXzqc2eGlFyPXcbVX6e6F8EQYKuANDBaDrxllkjmB0XGX
	 q0CbCLHz2wDoxXYt2swO5IO6Ico2QkCEoyaKEEb2VM3tMDuxwq2vK0wBBDfVscZNpPyVf
	 RJPGXNB3bCsMWWRFXFSxfsOkuEzrwVnOvcNyQfv464Aub7ACYa5GO2P1kLjOUIZ/Ucw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxqNFCp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CC4606A69A
	for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 09:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CC4606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHxqNFCp
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-682570df1feso954631d50.1
        for <linux-perf-users@vger.kernel.org>; Mon, 28 Dec 2026 01:41:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798450880; cv=none;
        d=google.com; s=arc-20260327;
        b=bTATNfxR/ljzJjEfpK0SMlP8yLsOoDkCGunZTMLksfxUSzxAJfHspffPHFuiSK+OCo
         O0zXyBB9nuBss0IqNnW/LwQtBg49Uajd8ejbqucbqgP5bwgQdChdh1s9H4Gcjnokxa/Q
         ZW1pcItH+EOVdZQNB+qEei1hPCUxtlYHBlUjqugnnWvntFxsYO9orH1erXoz1bNklpMV
         m05z5mcdKnqoA8nBnuZ+NGG3XRpiMJFy1C52foGP3wzC/jIF4r/wsmyTon2Lzb21MbCR
         o6YJhsGz3EH7BxyVR25pumB4YW5kHpcamRb7f6gza2IHDWCK+icmhCFKMeTA7KKhxR9v
         PMuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        fh=BiNCd20vIzlG1NbtQyTTiHnNom3ndoqCzx/iuAVWZWg=;
        b=HrC300tn+PCJbQ+OHSSO/wxBbe+pIQd/9Ei1J7+vmyKOLiRtCadP55s46irzZDO6RU
         etvUNzXJbAtw4gharNqDFh7WHCgkv0amCdVXu9xMAdQwA6i70eAyWiBpfbeG/D/r3wMi
         n+H5k/4kDW3YgdHt3sNEyWXtQhz8d76zlCJ18tYl3TN/JlKnlZpYXG5jqF5dGZiwSwtF
         VHuPAnBfb1m2g2/s3fKtATgQjlWB5+5i0hnRvEw4/WjaI4zeP0E4PoE33VDphZemA7Y+
         lPdoFZHm5UMjxcjenN2Hk0lkScwbzlwB4yMi6Ki3H7wBzlD1QH0EBn38YcxMjdkL36oA
         6utQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450880; x=1799055680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=LHxqNFCp9JcgCcpXwb31bsPjiOQt+B4KiREq09Lz3ggloz1OVTqWeevZ8tlBUYBZVm
         gcg9OFgmzfKs74sJXHKW3Rf238VlFLHljZ8VkskaeFWM9s+GyWiz08cK6I3uBsXJaLmm
         aQ7TLbTS5/nm7MaMfM2L5N8v7MDyX3cnBj2iO455ViLaZ9OOA/6v0OhsgERFHWBJgXv7
         1jtFrY289BY3LQUox4s1YKBYvU2JxjB86oYQnbBKvOx+Mcj7iK5zpR3IvaxVucrE1XNC
         SXvZko9hmXdwY2JqjIw6Lx08bL74hTVeSDSZ6QQUzfaxXz7eogRUPYhxFgbi09wdy/VJ
         iBvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450880; x=1799055680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wi8iVSxVqSnHeEZ+WSPVw/DdR2rPNDpNdp5qT0jbf50=;
        b=r5Cq0lwRORhxGReztisQvI/HLT/T5d8WUed3B+EamckHbZ+dfevY0Zq8fYwfu3Iml6
         NV8Rl2sXcjo5tViQvPhMzyE/h5vw5xrGHpM5OFhI8QKI8X5b6cWplwlETXBHY0pjLJJR
         wiUpSwPq64qN/vga/01uLISOIGXVjbN/mpYFARn4vY5FGX2fCXAbkC3JG84fC6poPDhK
         u5X9Z8T2n8xe42XoAfyuhSGSGQK7kUB0cZ32XnmJ2AyETB52UZCvS01Ja0V0CzWDHmPL
         QLterc4zZ0j5QBsAL4QNIaA8eTtM1D8MSGEODlsmJae0wAA1ykCRveKos/x2Aer5BmBx
         CniQ==
X-Forwarded-Encrypted: i=1; AL+hErFYCKVEQ5ABke2+Ma5K+cLb2LVOgYnzh1c3CffzH7YDANi6SeUoqB4gpM8AwVRukSAe17kGMVwr/87fHCKksT+H@vger.kernel.org
X-Gm-Message-State: AB4q+uGeLrWBbcTqWQf3j2jPPz1je5FXSpem19rttdo6RqzCLeEWRiQY
	l+PxMA4LkSvwXTEBGX+M/DGaVymQJlOUS2wIrws/O3OsV3tQGs+0Wo9vqNA12TMARGF7WeGDrK1
	6SiphJ8FACwpffRIG6iseg71A8mIaJks=
X-Gm-Gg: AZFdTZfcRSF1504RrJiX6O7Ou8DFkwAT3nK1bofU+c2idkyn2TyYxY3KVpdjpEPeLdy
	c/LWs5ELFVqyMaY5pGDd+no+mfWVC2IVqrYojnL3ODIm24uHZXXwIkr2OCllcIHZDIUt0Gw8fIr
	jiXK8rjMku0dePXtoDEA+qOnzIL3xyGC8OU5DFfjinDJjQINXQVXi3himAxSeY0lz16PaD4yunY
	p1jFzXl5TFtmwGntMAVS62b1EfHy6eua2CSLKsSDvO24D3gGgDBz8xBfedXNN6rTQa8mjWrcaV5
	YENAixeVkwlfTWkE12ECVKoZb5323ZBP6Gjzb6TKEFbxsscT7cfjvH/apb/y0M4R5nOlhALj/+E
	ZshfVmeE/C+eqlpSXs6kVugnQqtTkgcXByD2KUMM5vZwfXwnmV652z+JiWl7hIg5TtDwFwJ2pui
	2dfomQtK1M9S6YM0WkrDSJgkbZ1I3B6RFpHe1iGr3ZDLlp3d9toIUsnDx1m3HG3Nam/GAUOvkmZ
	iNSnE9RPMznWGpKKYnwuP9ANUCuHKMzi3733NzWaD+jGhMrFCxJ6vCs+YZ38Q==
X-Received: by 2002:a05:690e:1201:b0:682:5676:52be with SMTP id
 956f58d0204a3-68256766245mr1598495d50.0.1798450879684; Mon, 28 Dec 2026
 01:41:19 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
In-Reply-To: <20261224-rt-mips-preempt-rt-v2-0-be8ce9341ef3@bootlin.com>
From: Jonas Gorski <jonas.gorski@gmail.com>
Date: Mon, 28 Dec 2026 10:41:08 +0100
X-Gm-Features: Aa3M54oP9eXWkfPrjM6pDlfEqyWbMYdC6mL6Y56Lc8VXCAy8v5idQqP1l4_ipb0
Message-ID: <CAOiHx=nqp=z7capdjDJD38A5ZpA+XfOP6+0E+NpY2eFW2A4Kgg@mail.gmail.com>
Subject: Re: [PATCH v2 00/33] MIPS: add PREEMPT_RT support
To: =?UTF-8?B?VGjDqW8gTGVicnVu?= <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, John Crispin <john@phrozen.org>, 
	Jiaxun Yang <jiaxun.yang@flygoat.com>, Huacai Chen <chenhuacai@kernel.org>, 
	Paolo Bonzini <pbonzini@redhat.com>, Paul Cercueil <paul@crapouillou.net>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Linus Walleij <linusw@kernel.org>, 
	linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org, 
	linux-gpio@vger.kernel.org, kvm@vger.kernel.org, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Gregory CLEMENT <gregory.clement@bootlin.com>, =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Paul Burton <paulburton@kernel.org>, 
	Kevin Cernekee <cernekee@gmail.com>, stable+noautosel@kernel.org, 
	Petr Cvek <petrcvekcz@gmail.com>, Sashiko <sashiko-bot@kernel.org>, 
	Florian Fainelli <f.fainelli@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Justin Chen <justin.chen@broadcom.com>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
	Lars-Peter Clausen <lars@metafoo.de>, Matthew Wilcox <willy@infradead.org>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kevin Brodsky <kevin.brodsky@arm.com>, 
	James Hogan <jhogan@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, nice work!

On Thu, Dec 24, 2026 at 7:45=E2=80=AFPM Th=C3=A9o Lebrun <theo.lebrun@bootl=
in.com> wrote:
>
> Hello all,
>
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).
>
> Cyclictest worst latency numbers are good, going from 12ms to 115=C2=B5s
> worst case on EyeQ5. EyeQ6H goes from 35ms to 190=C2=B5s. System workload
> was a mix of idle / hackbench / mbw / iperf3 both ways.
>
>    # cyclictest -m -S -p90 -i200 -h400 -q -D600
>
> Please note that a good chunk of this series is not strictly required
> for *my usecase*. The goal was to make a read-through arch/mips/ and
> fix glaring issues. Hopefully others can test and report back; I can
> give pointers to anyone unfamiliar if needed.
>
> Below is a list of patches. A star means it is code I can run on my
> targets. The rest is all theoretical (because platform-specific code).
>
>    # Raw spinlocks
>    mips: {cm,cpc}: Make cm_core_lock, cpc_core_lock raw spinlocks       *
>    MIPS: module: make dbe_lock a raw spinlock                           *
>    MIPS: sysrq: make show_lock a raw spinlock                           *
>    MIPS: perf: convert pmuint_rwlock to a raw spinlock
>    MIPS: BMIPS: make ipi_lock a raw spinlock
>    MIPS: BCM63XX: make the interrupt controller locks raw spinlocks
>    MIPS: lantiq: irq: fix irq_set_handler API misuse
>    MIPS: lantiq: irq: make ltq_eiu_lock a raw spinlock
>    MIPS: lantiq: irq: fix trigger type handling of external interrupts
>    MIPS: Loongson2EF: lemote-2f: make the EC locks raw spinlocks
>    MIPS: Alchemy: make the BCSR locks raw spinlocks
>    irqchip/ingenic-tcu: Use a raw spinlock for the shared TCU regmap
>    pinctrl: ingenic: Use a raw spinlock for GPIO interrupt registers
>
>    # Atomic context fixes
>    MIPS: traps: enable interrupts before sending SIGBUS on bus error    *
>    MIPS: send the ptrace FCSR SIGFPE on return to user mode             *
>    MIPS: enable interrupts after TRACE_IRQS_ON in syscall_exit_work     *
>    MIPS: mm: tlb-r4k: do not allocate memory for TLB uniquification
>    MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes *
>    MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks       *
>    MIPS: SGI-IP28: drop the uninitialised spinlock in prom_cleanup()
>
>    # IRQ threading fixes
>    MIPS: Octeon: mark the PCI MSI demultiplexing interrupts IRQF_NO_THREA=
D
>    MIPS: SNI: fix the ISA cascade interrupts with forced threading
>    MIPS: TXx9: fix the i8259 cascade interrupt with forced threading
>    MIPS: SGI-IP32: mark the CRIME error interrupts IRQF_NO_THREAD
>    MIPS: Loongson2EF: mark the bonito dma_timeout interrupt IRQF_NO_THREA=
D
>    MIPS: ath25: mark the AHB error interrupts IRQF_NO_THREAD
>    irqchip/ingenic: mark the INTC cascade interrupt IRQF_NO_THREAD
>
>    # KVM
>    MIPS: KVM: free GPA page tables with free_page()
>    MIPS: KVM: make the CP0_Count hrtimer expire in hard interrupt context
>    MIPS: KVM: handle pending work before entering the guest
>    MIPS: KVM: allocate the wired guest TLB array at vCPU creation
>
>    # Config
>    MIPS: select HAVE_POSIX_CPU_TIMERS_TASK_WORK                         *
>    MIPS: Allow to enable PREEMPT_RT                                     *
>
> Note about the first patch: it comes from Vladimir Kondratiev's
> series [0]. It is here to make sure the series is standalone and we can
> discuss patches needed for PREEMPT_RT easily, as this one is key.
>
> My testing was done with more patches than that:
>  - some fixes on gpio-nomadik [1], the platform's GPIO controller.
>  - MIPS hotplug fixes, to be sent soon.
>  - MACB patches to improve IRQ management, to be sent soon.
>
> [0]: https://lore.kernel.org/lkml/20261123-i6500-cm3-pmu-v4-1-5a9f5351688=
f@mobileye.com/
> [1]: https://lore.kernel.org/all/20261218-rt-gpio-nomadik-v1-0-20f2845369=
c3@bootlin.com/
>
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

I have one fix for PREEMPT=3Dy I did while testing BMIPS, which I didn't
submit because I never got it fully working:
https://github.com/KanjiMonster/linux/commit/98098aabd43a3a05e192de4908ceb8=
ebd6505389
("MIPS: r4kcache: use raw_current_cpu_data instead of
current_cpu_data").

Disclamer: I didn't check if this is the correct fix, just that it
makes the errors go away from the kernel output.

I'll give the series a test later to check if BMIPS now works stable
with PREEMPT (it used to start to log "scheduling while atomic"
warnings, then eventually bug out and reset after a few minutes).

Best regards,
Jonas
