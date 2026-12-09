Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841725;
	b=YJSsGpLySYJlfK7bsE5o/XGvnmxOVpugkG97cht4Dz/VsBaBVCEPDqdyoC5/it6aJCN2
	 7VWc3abybzzEJgyI5uTCWNTHU9uB3G78iOP5Ff5zcJ/t876zcadEJy8Ev6qRpb6/Wd7rz
	 7rlERRj7ltomUXmDp9xnTBCqTuy8pHJel3Oy/YPOrt3Cu20aQyB2H8Nv/waGqjRo9Wk0r
	 aDwfo4GX/PkfjARjHytjmuQDfdmZC2GK6zfkQb8ycpaUYO6yGrvk2+iV8awdRbVL4G/Bw
	 iu2uJGmqV1DL5XWYLqcnzxPGzsuH+2JkKK3G4Q35P6x1teq/8w94x/9cjRyADRMFFNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WWjLx+v2wzG1fGscYofJ/iv5IQsdUJIXnpdQ5WJ8N88=;
	b=gwtaY+Crn0vPYwIDSRMJbW8DekBHPO9+KDK0FiV4InPjASEnsWBlf5FD9mD0jH6c1NFN
	 MYwNf4WNI8cGQqu9R3wJgxiPx3yNrWG/Jj/PYVNg1O6HfoasSyUvLh2ZMBbzQoz5DSfc5
	 sQDxg4QLGWtXGEA2pTsWDSxOcxjylsrrC2e7TD7ycbC8WcgKZcl+3ydLL0ZrKS1oouG4R
	 WIZD4IZxQ6yI+XaEy+BpARUh8tmZldW4ZShsnDzNfOi2WKiLZ5Xx910eQCWL3a92Nv1l+
	 RfoTuP1t+1mOHpfhBvQJwJpDLoDLUyhZGIWs7eNUy2X0+RKWKRenQ2fC4Y8vxz7ihGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaeST6el;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355D6606A31A;
	Wed,  9 Dec 2026 18:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QaeST6el
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F87F1F0092B;
	Wed,  9 Dec 2026 18:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796841725;
	bh=WWjLx+v2wzG1fGscYofJ/iv5IQsdUJIXnpdQ5WJ8N88=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QaeST6eljGkebhWGBNBIrgIH5gn5sG5FQvc2aaOtBcrmYIe7VbCGkiv7Dhnz+Yhru
	 fQFRVR8S/u3WEzStfVcbhpqtwhLR4KaSU68kuOnoBKZtet//44SIxaetTvazas9Tc3
	 THUsy2YntULpmkw1WBS6Q9INWuORuUL8NfWfPAfxsS8uOk0rhkL6IaYh+NdI5HMTu2
	 vWW218eDJb0GaLpNtvN01gucxGKr1COH/7UIKBG9qTS23DCUiTa4MKH+nQ7dd+TYtF
	 oPqkZFfV3CW2+3X5oEaz6yvP1Svo32RYDHssbN1+q9LL72AVsP5UVRrR2hdKLZNoad
	 sVRN8vt0Dn+ww==
Date: Wed, 9 Dec 2026 10:42:02 -0800
From: Namhyung Kim <namhyung@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
	Jakub Brnak <jbrnak@redhat.com>,
	Veronika Molnarova <vmolnaro@redhat.com>,
	Michael Petlan <mpetlan@redhat.com>,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/16] perf test: Structure shell test suites and
 remove perftool-testsuite drivers
Message-ID: <axmg-iEn1tPc3q--@google.com>
References: <20261207025812.925633-1-irogers@google.com>
 <axj-w89xvqxgqaXB@google.com>
 <CAP-5=fV1+8kD3tDdxA8pK4MAXn9+Mw3-CAk5ciy_PE8qa3wVjw@mail.gmail.com>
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
In-Reply-To: <CAP-5=fV1+8kD3tDdxA8pK4MAXn9+Mw3-CAk5ciy_PE8qa3wVjw@mail.gmail.com>

On Wed, Dec 09, 2026 at 10:35:51AM -0800, Ian Rogers wrote:
> On Tue, Dec 8, 2026 at 11:09 PM Namhyung Kim <namhyung@kernel.org> wrote:
> > Nice, now I can see it has subtests.
> >
> >   $ sudo perf test -S base_probe
> >   202: base_probe                                                           :
> >   202.1: perf_probe :: Reject denylisted probes                             : Ok
> >   202.2: perf_probe :: Add probes, list and remove them                     : Ok
> >   202.3: perf_probe :: Basic perf probe functionality                       : Ok
> >   202.4: perf_probe :: Reject invalid options                               : Ok
> >   202.5: perf_probe :: Check patterns for line semantics                    : Ok
> >
> >   === Test Summary ===
> >   Passed main tests : 0
> >   Passed subtests   : 5
> >   Skipped tests     : 0
> >   Timed out tests   : 0
> >   Failed tests      : 0
> 
> Thanks! There is also parallel execution of some parts of the test,
> bringing down overall testing time. There were 2 follow on patches
> from this series if you could take a look:
> https://lore.kernel.org/linux-perf-users/20261207215132.1626163-1-irogers@google.com/

Sure, I'll take a look.

Also I found the base_report test failed when it got sample drops.  But
we can fix it later.

Thanks,
Namhyung


  198: base_report                                                                                               :
  198.1: perf_report :: Basic perf report options                                                                : Ok
  198.2: perf_report :: Show CPU utilization                                                                     : Ok
  198.3: perf_report :: Header options                                                                           : Ok
  198.4: perf_report :: Latency profiling                                                                        : Ok
  198.5: perf_report :: Parallelism histogram                                                                    : Ok
  198.6: perf_report :: Filter by PID                                                                            : Ok
  ---- start ----                                                                 
  ...                                                                             
  -- [ FAIL ] -- perf_report :: test_symbols :: non-existing symbol (output regexp parsing)
  Line did not match any pattern: "Processed 82157 events and lost 1 chunks!"     
  ...                                                                             
  Line did not match any pattern: "Check IO/CPU overload!"                        
  Line did not match any pattern: ""                                              
  Line did not match any pattern: "Processed 13096 samples and lost 5.30%!"       
  Line did not match any pattern: ""                                              
  -- [ FAIL ] -- perf_report :: test_symbols :: symbol filter (output regexp parsing)
  ## [ FAIL ] ## perf_report :: test_symbols SUMMARY :: 2 failures found          
  ---- end(-1) ----                                                               
  198.7: perf_report :: Symbol filtering                                                                         : FAILED!

