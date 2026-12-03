Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324812;
	b=UPph4oTVCDyf/wVJvHrUxItXqy46FmXKKsnd+NcW2IAxT4wnWCL3kN6R081i6SvpoqMy
	 oWct2Els4rPvctFIPdS0LdRDZdZIbhF0CvU3B/w17RhK0KzdzC9Vvs5qVXTqCa3qpRV40
	 7+Osut9NlNSlQpB2oYCScKm1Uy9nI8+PeGcUhRkN9NudZoJgTp69XxkhJatKG9RIBFDXu
	 cNu67qi2FYkaxv9IqbwEKnsWWRAHmdbqcom2Gz4tWBy5mJj6FBt741jRT0nNFhA7kFOIY
	 JYgJyjKNVWViDRWfPkZfQBMcmdlYg1PtDsu1MYHTxuSsPzSSNBnRPaZH6ydN4V0oTPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324812;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=/o1wHAQ1SZAVcOFdlUQ3RrWyVzYJkMYF6SIWm3tQEaQ=;
	b=xF/jCP2WwcG6OZHSGYiyFXDW/Tfp48CNhNUn5Q8CdRnwmkWZaEITLoy3Fj9TA8C442Lk
	 2yYl/OyzngJRkkxF0qMCztp9yIuP+39ggkMQOu/qTuAVhVNeKV5n63IIzpqocbXlygtE7
	 s8bnhrSRkW4DH3sH61CvcD8yLjllgEfjs9XNFviprpq6bRX3aLDLzKKBr44rq3YQrQGkZ
	 TcEu5ITA5y+A0/B/RsYZtkgcDYcqzJTlNVlZY8Bb6JzcgzMnA9biRuGrWcXCMKG2PhFMn
	 W0UfTsKD6B8Umnz3pEZUJj59f/Lf04Xc06AjLPu2FftP+zu38PQ5YaNPYuabfdbqRQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrmdgCtp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9C8606A330;
	Thu,  3 Dec 2026 19:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrmdgCtp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7E511F000CE;
	Thu,  3 Dec 2026 19:06:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324812;
	bh=/o1wHAQ1SZAVcOFdlUQ3RrWyVzYJkMYF6SIWm3tQEaQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FrmdgCtpQSZi/TNb0GJ9S6pBdr5TsxWiyjMMSVk/j9xp+AyrBQ1IGmQj6TlrYZEts
	 IjgwuKuOujugqH1BB/mYHZ1OKLOsLx5mb2QTIDHbNDByp/qeNA3fBojsYcKB4XBMk3
	 Uv/5Ef+46i3POqiEdjN7WHCe9Axu+265vhkmbHGkFK8cXbHh52Ty4YDcVVuYIWG7Jj
	 mQjAbgPyebV28b7hABAs/J2ciSK1Cwpqnvel4ZHR75kb25F7Qdgu2HiakqDEVorqcW
	 TrDbgnuGbBU29hjgmwGm0RylVTjrequ5PBfw+AAZSowxgnbXqSo5JhOIZ+WPRtVQo6
	 GX5r16i3wzH9w==
Date: Thu, 3 Dec 2026 19:06:50 +0000
From: Yosry Ahmed <yosry@kernel.org>
To: "Mi, Dapeng" <dapeng1.mi@linux.intel.com>
Cc: Sean Christopherson <seanjc@google.com>, 
	Peter Zijlstra <peterz@infradead.org>, Paolo Bonzini <pbonzini@redhat.com>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
	Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Kan Liang <kan.liang@linux.intel.com>, Mingwei Zhang <mizhang@google.com>, 
	Jim Mattson <jmattson@google.com>, Zide Chen <zide.chen@intel.com>, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 22/26] KVM: x86/pmu: Put the mediated PMU context
 lazily on slowpath VM-Exits
Message-ID: <axG7vJnIkmtUWlDv@google.com>
References: <20261124002303.1785363-1-yosry@kernel.org>
 <20261124002303.1785363-23-yosry@kernel.org>
 <996526e8-97e3-4161-8e83-f10af12b9530@linux.intel.com>
 <CAO9r8zOeqNw-ihCVPxj+JwRYmZ1MBBSVCVC1JLPWOr9PEbwWmg@mail.gmail.com>
 <286d72f3-941f-4f39-a9ab-6903fa2762f9@linux.intel.com>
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
In-Reply-To: <286d72f3-941f-4f39-a9ab-6903fa2762f9@linux.intel.com>

On Thu, Dec 03, 2026 at 09:44:21AM +0800, Mi, Dapeng wrote:
> 
> On 12/3/2026 5:04 AM, Yosry Ahmed wrote:
> > On Wed, Dec 2, 2026 at 1:32 AM Mi, Dapeng <dapeng1.mi@linux.intel.com> wrote:
> >>
> >> On 11/24/2026 8:22 AM, Yosry Ahmed wrote:
> >>> Instead of putting the guest's mediated PMU context on every slowpath
> >>> VM-Exit, only put it on slowpath VM-Exits if perf has events conflicting
> >>> with the mediated PMU, i.e. events on mediated-capable PMUs or on PMUs
> >>> that deliver interrupts like guest PMIs.  Otherwise, leave the guest
> >>> context loaded while handling slowpath VM-Exits, and put it when the
> >>> vCPU is put (including when the vCPU task is scheduled out), or when
> >>> perf reclaims the mediated PMU before accessing it for the host.
> >>>
> >>> Saving and restoring the guest's PMU state on every slowpath VM-Exit is
> >>> expensive.  Below is the throughput (median of 10 x 5s runs) of a CPUID
> >>> loop in a guest and of netperf TCP_RR between two guests, on AMD Turin
> >>> and Intel Granite Rapids, with a mediated PMU before (eager) and after
> >>> (lazy) this change, and without a vPMU.  The rows are without perf
> >>> events (idle), and with perf events in the guest, in the host, or both:
> >>>
> >>>                           Turin                   Granite Rapids
> >>>                  eager     lazy   no vPMU     eager     lazy   no vPMU
> >>>   CPUID/s:
> >>>     idle        547.8K  1688.6K  1816.5K     687.9K  1386.2K  1352.5K
> >>>     guest perf  483.2K  1484.8K        -     631.6K  1266.7K        -
> >>>     host perf   342.1K   352.5K        -     418.4K   411.4K        -
> >>>     both        339.9K   338.4K        -     403.4K   396.2K        -
> >>>   TCP_RR/s:
> >>>     idle         43.4K    49.9K    50.4K      12.1K    13.7K    13.8K
> >>>     guest perf   42.5K    50.0K        -      12.0K    13.7K        -
> >>>     host perf    39.5K    40.1K        -      11.8K    12.0K        -
> >>>     both         39.7K    40.0K        -      11.8K    12.0K        -
> >> The improvement looks promising. The perfmon v6 introduces more PMU MSRs,
> >> the lazy PMU context switch would contribute more improvement if v6 is
> >> supported.
> > Thank you!
> >
> >> BTW, is there some performance data for some typical user workloads besides
> >> these micro benchmarks? Thanks.
> > Did you have something specific in mind? I used netperf and CPUID
> > benchmark mostly because I know they generate a lot of VM-Exits, but I
> > am happy to (try to) run other workloads as well.
> 
> We usually run some CPU intensive benchmarks, like Geekbench, or heavier
> SPEC CPU (which are closer to the real CPU workloads) , to measure the CPU
> performance. According what I know, most of workloads won't generate so
> much VM-EXITs as these micro-benchmarks do, so the improvement may not be
> so significant on real workloads.

I tried running Geekbench and a SPEC CPU subset, they both don't show a
material difference, which is expected because they are CPU-bound and do
not generate a lot of (slowpath) VM-Exits. In my runs, the rate of
slowpath VM-Exits was <1.5K/s/vCPU.

I also ran some DB workloads, which should generate more VM-Exits. In my
setup (or rather, the LLM's :P), two 16-vCPU VMs use virtio-net and act
as a server and a client. I ran Postgres pgbench and Redis memtier. The
slowpath VM-Exit rate was between 3K/s/vCPU and 17K/s/vCPU.

The configurations are as follows:
- pgbench read-only (-S -c 16 -j 8, scale 10)
- memtier_benchmark (1:10 SET:GET, --pipeline=1, -t 4 -c 4)

I got the following results (median of 5 x 15s runs, higher is better):

		       Turin                          Granite Rapids
    	        eager   lazy    diff  no vPMU   eager   lazy    diff   no vPMU
pgbench -S (TPS):
  idle          204.5K 213.7K  +4.5%   211.0K   133.8K 152.9K  +14.3%   153.0K
  guest perf    203.2K 218.1K  +7.3%        -   136.4K 143.2K   +5.0%        -
  host perf     197.6K 199.9K  +1.1%        -   130.6K 127.6K   -2.4%        -
  both          195.9K 199.1K  +1.7%        -   126.5K 128.1K   +1.3%        -
Redis (ops/s):
  idle          205.1K 213.2K  +4.0%   215.2K   119.0K 161.6K +35.8%*   129.0K
  guest perf    199.9K 212.0K  +6.0%        -   128.8K 143.5K +11.4%*        -
  host perf     185.0K 209.3K +13.2%        -   129.6K 127.4K   -1.7%        -
  both          192.0K 198.9K  +3.6%        -   137.5K 135.8K   -1.2%        -

(* Granite Rapids Redis runs were bimodal between ~120K and ~163K ops/s;
    mean throughput still improved by +8.6% idle and +8.8% guest perf.)

For these workloads the current eager mediated vPMU switching shows a
more significant regression, which is almost fully mitigated by dynamic
switching (as long as host perf is not active).

Of course, the exact benefit depends on the VM configuration (e.g.
emulated/paravirtualized I/O vs. device passthrough) and exit rate, and
as you noted, it will grow further with more PMU MSRs in future
architectures.
