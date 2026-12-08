Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710871;
	b=WRHnlOuUEZnJJ0C4UWRot5NIAC0f7zxzdsUjEllfcZsp0/rhh6o4tidZp0mcIiImtJu+
	 Yu74hNBHpJsdrAKEk1WyaFa4/GHp+no6nXuVsE/uCvNZ8RzbSm7jrkN6UNmZ/taW+Cn13
	 6k1h3C7cmr7DeOUpMUNz9ltg/D1w5fmgGfVbcE4/tIuQPZd64NU0fvHszla/cUm8Cybb+
	 IMdQGt2BfvFAxZWtNDks3Vb5+sgKGKDYQv0UiqOWj8XmNt6XLNhz+q/dSkTht5drXYgq8
	 eVJ5kjz0V3dNEJ9eTQLSCUqEr1Rv3l5eMp3J8BCrPYQNMOP5++guC/biM7x4q/bH1cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710871;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XAFXnFy/FM6U33lL55KEobBL28xqpTeTT1qHZLo6iu0=;
	b=n/B7J9Ff6ruM4837xK0wFya2cwZMmcJFnUppxz5OkZNDVgSq+v4B5vp3XrxGonuVd0tv
	 o1BCWtqD6hzJWNUS54kbzTRo14Euc5Wqi18A5qKY1EVlkZ9b2G+Hv9/BJ210BCVeYndcE
	 nGkqN5GPNZAsJ7BtsIp+hK5MJysQgr/Op61iSNhQBO8ToNskPNMItNDq1XSjmdgxNoh30
	 UjKu2Vra3kaD4BcC6aYau6yIsvr/jRGUfWgq4rE+IXyJ+3tI2VbV/PQ+gE7SSXbL7cS7O
	 epvJU9R/49Ami3hYfLkG58CgjAAgZiRvmR1l8LHU4/xJTDwgB8OaofvEHUPpVkIU2HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nb0T5dJi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69959606A686;
	Tue,  8 Dec 2026 06:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=nb0T5dJi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031791F0092B;
	Tue,  8 Dec 2026 06:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796710871;
	bh=XAFXnFy/FM6U33lL55KEobBL28xqpTeTT1qHZLo6iu0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nb0T5dJimXWOiFuijmEzsdseLA1ZrBLs++mkyM8t8U4W+Hwg/rQSfSEBkekpBW1wL
	 Lj5fRrobrR3JNiA0euLjIcIc2JfjQDFWbkznw1uQwlp+JWZ8UucDYJpG2156Uiu77M
	 Cl2Cerf3DFES4UIW2pNIxVt7ncHKmk1Vy2vqRZ3g=
Date: Mon, 7 Dec 2026 22:21:09 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: "Nabil S. Alramli" <dev@nalramli.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com,
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org,
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com,
 kprateek.nayak@amd.com, david@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, kees@kernel.org,
 acme@kernel.org, namhyung@kernel.org, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, james.clark@linaro.org, shuah@kernel.org,
 oleg@redhat.com, elver@google.com, brauner@kernel.org, tglx@kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
Message-Id: <20261207222109.2c2f9510f835a9840f11d3b6@linux-foundation.org>
In-Reply-To: <20261207025825.1253994-1-dev@nalramli.com>
References: <20261207025825.1253994-1-dev@nalramli.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun,  6 Dec 2026 21:58:24 -0500 "Nabil S. Alramli" <dev@nalramli.com> wrote:

> Under memory pressure, the page cache becomes a bottleneck and pages
> constantly churn, leading to a major reduction in its benefits. Certain
> userspace applications may have some intelligence regarding what pages are
> important, and can help influence the decisions that the kernel makes to
> improve performance in such a scenario.
> 
> For those situations, I would like to introduce two new advices to be used
> with fadvise. With POSIX_FADV_PIN a userspace application can tell the
> kernel to permanently keep certain pages in the cache, thus avoiding churn
> on those specific pages.

There are obvious DoS issues with permitting unprivileged userspace to
do this, presumably solvable by observing RLIMIT_MEMLOCK.

But isn't the simple answer to mmap the pagecache, mlock it then go to
sleep?

Turns out, there's an app for that ;)

	apt install -y vmtouch
	vmtouch -h
