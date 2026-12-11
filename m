Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974308;
	b=pWsIyR6iw5LSSYcpeQRmtG7K5fDDgSWO0HkgLqAqO2wjrq3e0C/xxrYgFvsrrv+yPsr6
	 Df4rkWprI3nNty4fqpDyhe6calJxkNX9y602Z8rucLO5CE5gyfWsofVQAb5Vxqo00Rdkv
	 DnD+DcuHivZ1/jKwrE3k9XtxpBhKzXzwkwuNSbJfuXY4GCOSizPTt3Pu+OHdHqqDonR61
	 bhx7kCHw5qs2hNyecuf0zACJNeFwcCXz3NUmSgNy/QiRrGADr6BcNe2ubZBXFP2tq+6re
	 kn5gPSl+ctEhvHeypW1AG1deKwcMmqkH48FPdl5PE1/rsVOCWR3jQVWOAUY9XG4IT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974308;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=RVfVonrjUe3+JgYkDdM+/gGRSprXN3kh76MeSdhO1iQ=;
	b=lSo2Kx2J0rvbnJOc75pd4N3ASeCdbwcv7FWr4E0BDVCMn0PmDxS3yfUJco5mxkSSthln
	 vRTkhpXzav9BwhHJqDDKkD9B9H/My78aLgmBzBHnlFwY4i7EeT6iw4D1mZypagljW2axB
	 BQaFMNiCOcp3u2e04jt4hjUEN1xr5cyAnQAJsTB0otytHPsbHicloh1dXTtggEBwN10QB
	 yenGjK9ZQ0D01MdiQ1DdI3M5+VI36elV5LGlOakt8Y03dO/1FkaGQwSyBY8HjmB7OyHko
	 NLa8pd9502yLvF0VO2YHGQsNb3pjrn5XiFdhJAlLKLwdBoHAjbD6E75dGPQNW01Gh1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L/GdizlC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3A5606A685;
	Fri, 11 Dec 2026 07:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L/GdizlC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 350771F0092B;
	Fri, 11 Dec 2026 07:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974308;
	bh=RVfVonrjUe3+JgYkDdM+/gGRSprXN3kh76MeSdhO1iQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=L/GdizlCzth1ha2BTMRzGFCDQRx0xSjrMv33zbc01YIjtGFQDAXoQgTmhbT3VLbn3
	 hAF5sl1umYB1HYaID3mcKjxbqKxuXf8kqwwxzQ21OQndfZsmq2yMK9TPasQhjbn9i9
	 xj2kgjhy/5FdFI/A5r5T+Fe9KWSRVcQDmx9sevhXjvzpsPgypOOfox6UxGKgFWSVIT
	 H0EDoqeRqbDrbS+6sgkh0G7oCT/2C8aqFXnlErQIW114h9RjMjQ5Z9AccMZa4/puaX
	 PfIDQZa21CNomAMnQDa3Ko47a1E6642qEJI2+6aa6q/PmNlZsblAt5fF73tgkH3wCj
	 3LkkTcbNfZ52Q==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, Ian Rogers <irogers@google.com>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Jakub Brnak <jbrnak@redhat.com>, 
 Veronika Molnarova <vmolnaro@redhat.com>, 
 Michael Petlan <mpetlan@redhat.com>, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261207215132.1626163-1-irogers@google.com>
References: <20261207215132.1626163-1-irogers@google.com>
Subject: Re: [PATCH 0/2] perf test: Fix missing lib JSON install and
 undefined header metadata
Message-Id: <179697430816.328604.16732737794609826664.b4-ty@b4>
Date: Thu, 10 Dec 2026 23:31:48 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 07 Dec 2026 13:51:30 -0800, Ian Rogers wrote:
> Two small follow-up fixes for pre-existing bugs in the perf shell test
> infrastructure uncovered while reviewing the perftool-testsuite
> structuring series:
> 
>   Prerequisite series (needed for patch 2's base_report/test_header.sh):
>   https://lore.kernel.org/linux-perf-users/20261207025812.925633-1-irogers@google.com/
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


