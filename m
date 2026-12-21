Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864408;
	b=LmSHDaecBQqwM6nkYqFf/p0NjVmjf1KTtTeh+pgAEiuT+jfyr5xXaNqycJoORoFjnvwo
	 EoDmE86lAHgStf9gVPMGn64M3th58xu+ugsmwjh1ojtV8ME7sHibMOjtM/hF14Kg+A05v
	 z+5VVkq9wph6ltkuSpKW+Ub9n/VsEWW3N8u5cuvxA0PJS2Y6CqYCPNlCx5h4mYOwCdcdt
	 1XX8AyU/9tP992NMn21khCnHKG1Bzc5ezak4lPkci2qGoI4kEAhjKRtzs1rFY0G35JHXm
	 NmeRorc+TAP5boqPcF2cgkm9sLSEH7I5aU4nIQB9goQbz/jxu2Vcw10KJ35/VwJcf4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864408;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Q2475QeXOlYkIRigR9+U2ahBD+8TD5D1FiaR7xHA0Fk=;
	b=Bx5aq6dVq5O+FZSr6oyLSozI1PTnfr3W5xSX75J8Ev26ZmVNBZWKZwCovgTK0H5T6umU
	 dmq4oTGf05IabHlPwE25xFApGj5y26evxngB/YnT2i5JNNvpcRn+9AKU/9e+TTlYHjlb0
	 FAVsGtkVGbCT8Kp0EpU+887FzWR5xJ1eixtffGdczcTtk96v5hz2JG8dpqypdWN1KdcES
	 4bq4iBKUF8mX9tCuYNvQ3r266pwzCFcx6GbFDL2YUJJJpsLhincvsUoAPxumTz53GHXAe
	 KN7JwMRQsa0kFpdpTBnL6BqwEzlCpvcQWxDDpa09Jp3uoaq540WK8TnMV1UKHTwWaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0XqMBCKL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=eI1REd6K;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85008606A333;
	Mon, 21 Dec 2026 14:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85008606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=0XqMBCKL;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=eI1REd6K
Date: Mon, 21 Dec 2026 15:46:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797864405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q2475QeXOlYkIRigR9+U2ahBD+8TD5D1FiaR7xHA0Fk=;
	b=0XqMBCKLwScLYSh13CTZi7wLpRIr0+DUudC7FOdWJbDKadScSMqyo6qKiIVrzPXfP00DEm
	mq54Lkj66BZ26aDadlQZI4oFGyKb5vshPZTYegeu6NAxvLQpMp0xisyeMCjH8fFHClVroz
	PLuxaDIq5vg5v3gfle36iguSRsdqANTFrUe+j96gblUIb6r1dtXEXrBqtOagAaVteWa2TY
	ot/5u+hzgHg6g/JxcgvD35UPoJX/jrlLyto6GUaVMKQSIBxl0ZU2XAzW0UUbUf14M8IDp+
	e2jKPbHWqnqgF2bYJFlcS+nMACGUR72FpzBqZNX5w2MrRciSYtPML8wVpyP7Yg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797864405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q2475QeXOlYkIRigR9+U2ahBD+8TD5D1FiaR7xHA0Fk=;
	b=eI1REd6KcW8B4lFnAiSq/SYlUcH9oBRkLu03sMN6BPx1TpMRS1DMnWlpvUrUokpodtxrPd
	TZh2oGo5uWjBqzBA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: =?utf-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Burton <paulburton@kernel.org>,
	James Hogan <jhogan@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dengcheng Zhu <dzhu@wavecomp.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Kevin Cernekee <cernekee@gmail.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Wu Zhangjin <wuzhangjin@gmail.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Atsushi Nemoto <anemo@mba.ocn.ne.jp>,
	Huacai Chen <chenhuacai@kernel.org>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sanjay Lal <sanjayl@kymasys.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Qi Zheng <qi.zheng@linux.dev>, linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?utf-8?Q?Beno=C3=AEt?= Monin <benoit.monin@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	stable+noautosel@kernel.org
Subject: Re: [PATCH 12/21] MIPS: SGI-IP28: drop the uninitialised spinlock in
 prom_cleanup()
Message-ID: <20261221144643.khk_HvdF@linutronix.de>
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
 <20261218-rt-mips-preempt-rt-v1-12-860f28dc63e9@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-12-860f28dc63e9@bootlin.com>

On 2026-12-21 14:03:37 [+0100], Th=C3=A9o Lebrun wrote:
> Cc: <stable+noautosel@kernel.org> # did the code even work?
> Signed-off-by: Th=C3=A9o Lebrun <theo.lebrun@bootlin.com>

It is a UP so unless lockdep was enabled, it will never complain.

Sebastian
