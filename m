Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198454;
	b=fK/GW8TJluamgxP8sYi8ARSZ2r7Jb5a9fUcjUz7eLiD/rvOOsPh3QE9LNJ3aBtctishS
	 gBCSkhbtEe0+TqB2HvtWb0ZG3Nf0AicG4LnEWktzG5sy5q15FjdluNSeBXpQUJ2z7p+Bq
	 1ffrw0LbDuF0WByJAYhALr1UVeg5iW0d3w2/w3xw6KI6ms+mQTHMO/8nOl0MyA7AYtJZQ
	 a/kSVdiPfPG2MPljXGiAGD6NqzKGoTq4M6m1P9rluFt+AW5pR5fBvfE1QHdlmTizMXneB
	 qF/cRXRmIUeTxCfu38mlcbzhgDGn7iq4xhNDYxT3XMNkdW0BPzyq69MFKqNu8ArXsaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198454;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ra11YUsuM3CbMqQKArKFS/P5WZ9GKpqkqL0HSd4oLIA=;
	b=aPa7rxPULlQXvznI4ljo6irPhz2InYhxafdoEESlocMzbNqcXCSDqiaoCI036rHrM6qM
	 uEq6ilRWqU49M9jCVdUF7gRxEu2wowQgnnQaQSrtTaIKQZybK3+7YyOWPKe9jjv3LSOQD
	 gA1wEoN1M6zTV8u5Ao3P/5bLmkgFI9Fv9nne5nRevlEMfHvWMV71hXOvQTBSImYn7iXyt
	 IBx/wiro5t2aGy+iVquCgZ3J1hwlLM+cUUZCjL6vcJHB4bR9mc7pmk14XBYepyDi3LruW
	 0SBv0GkRpBclDYQnLFP+w+1I1k/LMqdpziVmMtkItRitQvlkh8+6bQUeNBNwYla9SlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEmfdkMx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A45F606A32D;
	Sun, 13 Dec 2026 21:47:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEmfdkMx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6771F1F00936;
	Sun, 13 Dec 2026 21:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198454;
	bh=ra11YUsuM3CbMqQKArKFS/P5WZ9GKpqkqL0HSd4oLIA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=cEmfdkMxbFfPOBwqmAyiX+CXCGNPe9PHcsP3kjcsNk5Bs5bnEWX9jswiegWuN7kOH
	 weprFhzNFPlN+V/22y3OM7ubi4PK17mkhmpA3zO4idUIquPF9cIwjsLRnx7+1Ci7o6
	 ZvzhbiYeNn0YAgoizp9eeCYCrwZXSO44VSUBS2jAiRya+yZgfUYnWt0aey+K4M+hHm
	 CzDNICvsJ4gzmi4lHLpsKad6JD56pFa3G9JAMP01eDS3c5SFvNDh8JNF1rTFDibMl5
	 Mqwqkra/LdRJuM1Knt1Mzk4Lsadr2YeCQo2N0Ozr1Sa4JX8341rTWR+qGo9rMjiuuw
	 es6K8SXjqb33w==
From: Namhyung Kim <namhyung@kernel.org>
To: acme@kernel.org, will@kernel.org, bwicaksono@nvidia.com, 
 Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: john.garry@linux.dev, james.clark@linaro.org, mike.leach@arm.com, 
 leo.yan@linux.dev, peterz@infradead.org, mingo@redhat.com, 
 mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
 irogers@google.com, adrian.hunter@intel.com, sauravsc@amazon.com, 
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
References: <20261210032150.559129-1-jiangtianfeng@linux.alibaba.com>
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
Message-Id: <179719845336.346765.1981018567728153942.b4-ty@b4>
Date: Sun, 13 Dec 2026 13:47:33 -0800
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

On Thu, 10 Dec 2026 11:21:49 +0800, Jiangtian Feng wrote:
> The load_average_latency metric divides the number of outstanding loads per
> cycle by MEM_ACCESS, which includes both reads and writes. Since the numerator
> tracks only loads, stores incorrectly reduce the computed load latency.
> 
> Use MEM_ACCESS_RD as the denominator so the metric divides outstanding loads
> by the number of load accesses. For example, 100 outstanding-load cycles from
> 80 loads and 20 stores currently produces 1.0 instead of 1.25 cycles.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


