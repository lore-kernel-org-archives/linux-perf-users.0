Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.0.186.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953710;
	b=0vysWCeLxafyow2xNfflHTCBXUaAEPuCXhP+oQlBflTt9zhgGYkROVwuCrnQcvcnFa3r
	 d/zpZKaUQcOnn19iNWWNlpotZX+oH48ynmWUhUGGClqmntgSMqpc5lhLdbUKOTu60xayJ
	 qbJwVbTT4TdiAztrWSB8j2CQoRIzqq4a9nso6Ge6MQr9V97ryTEbamdagrwRhl45heQg8
	 tp3WmAX33pxebhdajI/0SJ4dM1pBqxLH6CSKczEGY2VaOO/J9MY4B3zfmUnAydD75b/2S
	 CNQa4/670lqR5Vsrqy5YsbYniMSamQCsyMG75lR2hbghldabvGUBJ3NB7m/Vgpwhvnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953710;
	h=DMARC-Filter:DKIM-Signature:X-Thread-Info:x-xsSpam:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=juHH06reciELabSs/7EUbmaa5mD8qryQoc7m2Q8FyWU=;
	b=sfJ6kfEZ0Ie9DeIargNUUbN+46qCh2QmMhX94gAug1sG1AaPprYE8kkE8y4h4hCmidmk
	 tLuwf0RAdN6B7f1nW2wYcOu5sNmXXYWLB/xtihw9AOHSe43IFKsUS/GwyJbifYk4sfcQk
	 KFxGSYCrODz4EGHEqjvA8C93hxDrW/T5TAav4mqVyJYg8vhyXY3J2cnW2dxaURVXo4GbH
	 cmRoWjptnoLa4/cPQdALyTW3ykiyJ1kzx1S+nmuB0QEGFX/TTo9ax7HDQ0jqReW0tq5+x
	 mZirF+GA5eUWirRSTy7HeT763tPZZwJkbRRvmVa7i0fZMrP53eKg02h/LyGQf/B9Lhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nalramli.com;
	spf=pass smtp.mailfrom=email-od.com;
	dkim=pass header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=deuHbT+M;
	arc=none smtp.remote-ip=142.0.186.134
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A7B606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 01:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96A7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nalramli.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email-od.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=deuHbT+M
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796953710; x=1799545710;
	h=content-transfer-encoding:content-type:in-reply-to:from:content-language:references:cc:to:subject:mime-version:date:message-id:x-thread-info:subject:to:from:cc:reply-to;
	bh=juHH06reciELabSs/7EUbmaa5mD8qryQoc7m2Q8FyWU=;
	b=deuHbT+MoqD1x/zgN0Ozrwp1k3UsAKsTuh/7ac3YIabt1b7p6CLvJLF6LoySxfV/VMIJp5733Le/nix1zHM4Vrrz1VrS/n7izrdOdJXb9lIMJeK/r3gqELNBszucVVPTMsB8+pg14eE/ZRj8941PqhqYacenJy2KvZqFT8ItR8U=
X-Thread-Info: NDUwNC4xMi4zNWNhMzAwMDAyNzk4NzYubGludXgtcGVyZi11c2Vycz12Z2VyLmtlcm5lbC5vcmc=
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from [192.168.0.216] (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 2EF102CE04A4;
	Thu, 10 Dec 2026 20:48:20 -0500 (EST)
Message-ID: <e2b7d945-8325-4248-8c94-88a2f0ac8a05@nalramli.com>
Date: Thu, 10 Dec 2026 20:48:19 -0500
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN /
 POSIX_FADV_UNPIN
To: Andrew Morton <akpm@linux-foundation.org>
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
References: <20261207025825.1253994-1-dev@nalramli.com>
 <20261207222109.2c2f9510f835a9840f11d3b6@linux-foundation.org>
Content-Language: en-US
From: "Nabil S. Alramli" <dev@nalramli.com>
In-Reply-To: <20261207222109.2c2f9510f835a9840f11d3b6@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 01:21, Andrew Morton wrote:

Thank you for your comments.

> There are obvious DoS issues with permitting unprivileged userspace to
> do this, presumably solvable by observing RLIMIT_MEMLOCK.

Good point, I can put some safeguards into this system.

> But isn't the simple answer to mmap the pagecache, mlock it then go to
> sleep?
>
> Turns out, there's an app for that ;)
>
> 	apt install -y vmtouch
> 	vmtouch -h

But this patch provides a way for a userspace application to make the
request directly from the kernel, without having to install a separate
tool to manage the pagecache. The application already knows the file
offset and size that it wants to pin, so wouldn't it be trivial to just
call fadvise with the new hint?

