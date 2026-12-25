Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198105;
	b=Kr1KoznfV4QzV3GMuIursqCgnbxQwIiPJistcyISRYiPjmhFAi5UY3+CNlYsXLYIHCCY
	 M+biVS8iribdGLqd3n74esOo34Bb2Isk/HUWvi3wY8Rs/eH9Sn6dgt4Hkf6ZTCQQ2fr4/
	 996tJqX+ePbTE5R5x/0LIclih7s8xp9i78NPkDLrvqvh8ydlqON3zXUQJFAGAIqgLBlW6
	 ghC3AMvgkiB0gKGAms4X7goudmEoA0dYH924On5f7ggmVtJrhStew2QofeWE8xIq3Ta94
	 BvNmso/wOZ0N7UhkEp/4bDIurMCx77Coo6MTXYQIB7b9CQHWuLF2wO4fsdkHBMzZBoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198105;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=09iyWIW6819xKkQ2hwUZCKXB8XnGdJxbqixmUfi6a78=;
	b=t5E4Ibn5fZddliwBXa4I1eyuc8N6l3yTgCOemExXuYue3ygSgmltpNMXVk95G10QlOaI
	 aH3lGfaXEfdkI9fDgsshh0ffbC1B57kFkv1Sc+kMxFDbAunJzchsVngGSFD8yyoakv+8I
	 6CYgvBP4aphPIIk9HdXmZo/Rz5dmNLMaZYMq5EyzlmXm3OOqwkzfwIEPrDRC+dcuwd4bn
	 FT6BCPgMoDEEb9UJZj6Kpv6z4DQ7oUvih6JLOre7sCu9ZLsdGI9Ev+J8JC3XYhPW9H79I
	 cHizLYlhuqHWOQoLwAhH67F9yjK3p3AQnWnwclGr1e4OTpxo9oXo5FFogCWphpdZ2Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VSlky10p;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6461606A31A
	for <linux-perf-users@vger.kernel.org>; Fri, 25 Dec 2026 11:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6461606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VSlky10p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798198103;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=09iyWIW6819xKkQ2hwUZCKXB8XnGdJxbqixmUfi6a78=;
	b=VSlky10pJDpJzT6gYnCe0U7m800GksNppvIoC6zvGI3zL+TLjzPhUIoUL+vTS55NTF6g/6
	OqlSDHih2axsAEkrS5ID2K1++My9i/UeuZvRDJkaO/SOwWHKE7jfeThqIT4/xo5sRY3K9M
	T4X6FhDChoG6Be3CWq4tgvS1K5wx/pk=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-504-aElOW272PP2aBaG9GcMKHg-1; Fri,
 25 Dec 2026 11:28:21 +0000
X-MC-Unique: aElOW272PP2aBaG9GcMKHg-1
X-Mimecast-MFC-AGG-ID: aElOW272PP2aBaG9GcMKHg_1798198099
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 238DC1800471;
	Fri, 25 Dec 2026 11:28:19 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 26FFD180063D;
	Fri, 25 Dec 2026 11:28:14 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Fri, 25 Dec 2026 12:28:18 +0100 (CET)
Date: Fri, 25 Dec 2026 12:28:13 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] uprobes: Fix 32-bit offset truncation in
 find_active_uprobe_speculative()
Message-ID: <ay5TTb274BEuQVMZ@redhat.com>
References: <20261215221644.79-1-ndokutovich@gmail.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215221644.79-1-ndokutovich@gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/16, Nikolai Dokutovich wrote:
>
> --- a/kernel/events/uprobes.c
> +++ b/kernel/events/uprobes.c
> @@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
>  	if (!vm_file)
>  		return NULL;
>  
> -	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
> -		(bp_vaddr - vma->vm_start);
> +	offset = vaddr_to_offset(vma, bp_vaddr);

Acked-by: Oleg Nesterov <oleg@redhat.com>

