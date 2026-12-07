Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627298;
	b=EdSvg7WzHN8G9yclxCmpgzX6iYqpprebIn2GoCLPRjsXyMPwYO8uOVppEzFPuyRiGWoy
	 5n0mi+ai4eWDq35UKb/e/fzQXQTuOAI4idZ8biakuamRRbOMhvhU7zQWnxbGpkwx/NXS/
	 C4aq4zIIYJJ7fFxVk1TIKmhuXDALqwxV2gUuWMfwvHL6C8KNzMPyg828xIju+W2EPgW7S
	 NZAQtyyCwWONVWpnmsdd5PY8Bi2Yz4j9uy43ky+/qpy+RpNg/teklCu4eoIdd3dw2IXor
	 ASRhzFNcT/CeZTJjJIXfyFDBZQyL2IXFN8v/nYWHFZl/RMx88kIaFQtJnvPsHv5R2zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627298;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c7+wDqZKnMeDfHlEriiHn77/GXbbgUHd1U9c5pOkW8s=;
	b=gcA5MfXJatSZ/q5o6WTGKGgsrJ3DktE2DhaClT39rPHDtKehJRKX2nmLpttVkp5p1syB
	 zjms/sCWS8cB4WDfu3IwYF4oWYQfLxvduN64i17E3bhY75okC5dh+WxnuX9gHumXbQ2Dj
	 Oj0RJU5gxBFnKBcRR1ZuC1Z250Dz3ADgQ99rGsKigb3J19XtEGZw2IpAWR8+PjgbtJbKz
	 EOnKoCTwpiXPwHBaaoUF1Zx/A6OfOF3s9KZJ/LaFitn5VEfYmIJQHnmsECQjslKhdxbdN
	 HBZKczqDEi8SZYdFX5CXJx9+iBEsTBAeDeNza3J/l4kkIX1+oYHFk7miTu2RS2jumDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wzdz2EJh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B56606A338;
	Mon,  7 Dec 2026 07:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wzdz2EJh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2782F1F00A07;
	Mon,  7 Dec 2026 07:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796627298;
	bh=c7+wDqZKnMeDfHlEriiHn77/GXbbgUHd1U9c5pOkW8s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Wzdz2EJhFglIagcA+U5geOrfU4dXMGzgzH/MKf6Cg5UHwxcnoWJytKO04hjmLaVLi
	 BynZrc+BfP8dKoOQwglgpGWEtSVPwBp3Ub99oXTlNfB+ojcggxCZOBLHS0qKp+2oEp
	 CnGiAcLygmMPcTeLo+M0E2FOmddEhUUz/JpdF8DNBZ93wsYZVs591dBAo5QXX3aaMF
	 06Zvi9+feTKuXUNn4oIBvHjHj1Pohul+SMJzckKkH9/sB4yiiO4H4Qv/k9SMVHVLVs
	 0QqaaNVY0yULKMFKepC5MkSoXc9dMZXbxhmNhpGsX74FLU0mD5rAsmdJOwoHKXmToB
	 2B2lfz/fPHA0w==
Date: Sun, 6 Dec 2026 23:08:14 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Lalit Maganti <lalitmaganti@gmail.com>,
	linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 3/4] perf python: Add perfetto script to open profiles in
 the Perfetto UI
Message-ID: <axZbXsaI9hSa2NnN@google.com>
References: <20261115003916.1873857-1-lalitmaganti@gmail.com>
 <20261115003916.1873857-4-lalitmaganti@gmail.com>
 <sashiko-outbox-215158@kernel.org>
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
In-Reply-To: <sashiko-outbox-215158@kernel.org>

On Sun, Nov 15, 2026 at 12:53:07AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf python: NO_ID sentinel mismatch in process_sample()
>   causes ValueError
> --
> 
> commit cffb2c3ec0bc0ef022e32f9177d74617f3f52e47
> Author: Lalit Maganti <lalitmaganti@gmail.com>
> 
> perf python: Add perfetto script to open profiles in the Perfetto UI
> 
> This commit adds a Python script that converts samples in a perf.data file
> to a Perfetto trace and serves it to the Perfetto UI, along with a shell
> test for the conversion.
> 
> > diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
> > new file mode 100755
> > index 0000000000000..e168b146e5385
> > --- /dev/null
> > +++ b/tools/perf/python/perfetto.py
> > @@ -0,0 +1,625 @@
> 
> [ ... ]
> 
> > +# perf reports these when the sample type lacks PERF_SAMPLE_CPU/TID/TIME.
> > +NO_CPU = 0xffffffff
> > +NO_ID = 0xffffffff
> > +NO_TIME = 0xffffffffffffffff
> 
> [ ... ]
> 
> > +    def process_sample(self, sample: perf.sample_event) -> None:
> > +        """Writes a perf sample as a StackSample packet."""
> > +        if sample.sample_time == NO_TIME:
> > +            self.nr_skipped += 1
> > +            return
> > +        self.nr_samples += 1
> > +        event = str(sample.evsel)
> > +        if event.startswith('evsel(') and event.endswith(')'):
> > +            event = event[len('evsel('):-1]
> > +        seq = self._sequence(event, sample.sample_time)
> > +
> > +        stack_sample = b''
> > +        pid, tid = sample.sample_pid, sample.sample_tid
> > +        if NO_ID not in (pid, tid):
> > +            self._update_names(pid, tid)
> > +            stack_sample += varint_field(StackSampleField.TASK_CONTEXT_IID, seq.task(pid, tid))
> 
> [Severity: Medium]
> Does checking NO_ID (0xffffffff) against sample_pid and sample_tid miss
> samples without a valid PID or TID and raise a ValueError in varint()?
> 
> Unlike sample_cpu (T_UINT), the C binding exposes sample_pid and
> sample_tid as signed T_INT:
> 
> tools/perf/util/python.c:
> 	sample_member_def(sample_pid, pid, T_INT, "event pid"),			 \
> 	sample_member_def(sample_tid, tid, T_INT, "event tid"),			 \
> 
> When a sample is recorded without PERF_SAMPLE_TID or for a task with no
> PID in the event namespace, sample_pid and sample_tid are -1 rather than
> 0xffffffff.  That passes the NO_ID check and reaches seq.task() ->
> varint_field() -> varint(-1), where out.append(-1) raises ValueError and
> aborts the trace conversion.

I don't think this is realistic as TID will be always recorded, but
better to fix just in case if it's simple.

Thanks,
Namhyung

