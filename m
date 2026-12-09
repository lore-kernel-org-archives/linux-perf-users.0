Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849577;
	b=fWVTWuq7fjb6oVl5fUE18lnNYdbMoocCwh76EMBogi78jyilcIgFVy7viN72gRC0hglq
	 q66SCMkfk0fHMXK5ADZKYhEFxhiER4IvxeW9aBxwZmvJ3JUkKy4P6bYFeYf3mR+bfMKd8
	 jYPkp6zwwqAJbJ4I+lwLnzDcENoAR7LXhnhrivfCEiaqZq32bI1i4+bFfbL42xv/ppVIY
	 4Mzq8ReXPZee2b2jIl85Vm22MAe17rAxfJsi+KR8VTRcbgIYVp1rb1KbO4+NWnqJdQNar
	 lpgKdt6wZ2+duxCRKBVGYYHtd0dwfG4xzY5mTQ4WzAMlAV9kyjMtwXOoXLyX6MLGM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
	b=DLHUizOO1iRP6p/JAJ9e9TxcCMDDKXnUcZfHcU4dqhp5Th9KgQDIf9zbU4uIxEqBumH0
	 40mr9j3hDhGMFX0gVfLIcE48L7hPs5tSavbEjWMtQEmN1RkdekYi8QK0VkzAiSvzNeFvW
	 58ZHWQ69zwJB2kSaESxONlmctL19m+48AwK5koGtXEePlsn1psCWD338xP88L7HDrV1re
	 A1phVSNSAZ8FhSJYgYbXiABfMYOL5R63o+BaeBVHMcwqzhTxfP7otCH1mWf307wieIkkB
	 7HJhK5p2thNr7oRLAwfNKOg0opQrd2F65rv2CimAgFWwprE4Rzw6Wuc4LAxvy6nwsFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C04606A331
	for <linux-perf-users@vger.kernel.org>; Wed,  9 Dec 2026 20:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C04606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ei6VN6te
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7db23484485so475986137.0
        for <linux-perf-users@vger.kernel.org>; Wed, 09 Dec 2026 12:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849576; x=1797454376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=ei6VN6teZqQzEGmRL21VlQjZT6EM8MswN1/YwmurYP2U8+xR8qDFKzftrZngAcVvmI
         3tnvLkCKKdY+aAI0vUg6+ojzdvGpjwROzQDQ4vtPhP2n+Qv5+5a8q+ek/jKragwDvgSj
         8nOrPVe00+7p9cC9wCI4mRhd1LNrKo377ncVOmEK5i3XoNb59j1svtqzFyAYlydDMoj3
         smek+KCDGqrUYvPFhrUeqR5BwY6bAqMCMLEB/Xxhskha0OKbVjcUs5biZ6RDUko4PpUR
         apNnWpRPsubXzXiuZbW1QpN0OgphzevUB3fVLjuvC5bI77qlyB7qoJvlhhHoaYViUPYO
         Aovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849576; x=1797454376;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GO44iWqbjXeCx3BskxEARv0DNMUEJQW/EIpoji7BWoY=;
        b=b2edG3z1Gr81er42NmVJy+PVrP3o6/OukGbIMtRO6Xh7Z+9XIWpSpDHxslmoLmcRzz
         olyNC9WXd+kBlpXGR7aPwBoleOuxU9trbv9/fYqAmgDhbR8u8mIvcLgZ+CHby3Vhvw8+
         sV0GES9aRVNqG92HQCDW3CawnJtx9KfpAQ39nrehfZmjm+fdn5LvEQfF4htQAY4iK6H7
         lnG5xwCnNgh1+d9yq/TuqNQ0HS71HUHjx51jo3/UfVgMO8ieqqtjS8UBmqzyZOMjPvKe
         6yk9Cz1iA3pfQ1AP23L30miSB4+GL2LXM9lWJjDX2ESYPwr/EglQy8p8hUIDOn7rLQG/
         xgEg==
X-Forwarded-Encrypted: i=1; AL+hErH0C5qXa3a5nuZV+eGgCIXhPqBAPIGm9dO+iGRAuUvYm8m0ahXayqWURAxj8OwNMShOlUV3woCadcLp0mCrgsCM@vger.kernel.org
X-Gm-Message-State: AB4q+uHo3grL2nHZfDVuJQHZh2ra/itZ1YDhrjb3PkMFscZnQWD3v3z1
	cthl2cbQWYxdsdLm5yIVQxFupE32+Zv4moi1ZLEW8Jnv5f1d09kw8gDA
X-Gm-Gg: AZFdTZcN7RcMve4lr3+aCZD8O1O9gZ9X8jfNpJa1le8olZDRZ/DDzaRh8uwl2xcc4SR
	PLUUBaRJMrO+GaLqlttlHWTh8ZCuv+8Ulqe3wDL22ASW5cJZ/kIhTtE2FPkrt7fZFC15wJeO+TR
	cMOxdGv3isl2oVUh2tmOkxgknP+aFqfLp47U3S3qn3kGKLBTR0ZzKhC3XNmdFOwQYFaujZO0I0H
	NfrfjI6Yt40rV0YemJ6ZLn8gFkMC2WwdNEX6Hyw7CIYqKqOpyJMKECLOgH7KeiR8GXIrPSSDSpq
	+cx0h3G7ADvqZvRPJ1OFuVGg7YB71eYIVvH/Cwgkl2Heos5hM7xcRLUC1YbaVdiGqmrQepRp/PR
	rl+foYMknTwahCn0AxYeQtuPXlT4ycUxfSvxAAS0x+J2lUiEvy28pkifdQsBwTqZHvQk+ZoAySw
	onotXpmkSmPhn1WN5ptHsdDJnBY1n6GiR7nS2XvIRrmaiwtl4aF8ipTw+Izo9hEDw8r7uovz3Wq
	agv2p+NwaN5GK4r86EpTT/IxikimePCT31MqdGp74wCWENZujRo4tFoZq82X0GLFFd1bPnNoop+
	KqZ0IU8TOFe3J9IIdj1Xuuvxg8O5qBzgt4RD3g4ocmnGZe2pubEmbuHiDFWwr98+12jXjdf8oyH
	AE/v4R1B16Q+lvDkO8B2GEmz46mE4OiTDcw==
X-Received: by 2002:a05:6102:390a:b0:7cc:b162:ea33 with SMTP id ada2fe7eead31-7db48f7e0e3mr1788188137.27.1796849575691;
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db4851d5f6sm1290768137.7.2026.12.09.12.52.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:52:55 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:52:52 -0800
Message-Id: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
Cc: <akpm@linux-foundation.org>, <viro@zeniv.linux.org.uk>, <arnd@arndb.de>,
 <seanjc@google.com>, <pbonzini@redhat.com>, <jmattson@google.com>,
 <axboe@kernel.dk>, <chleroy@kernel.org>, <david.laight.linux@gmail.com>,
 <david@kernel.org>, <chris@zankel.net>, <jcmvbkbc@gmail.com>,
 <dinguyen@kernel.org>, <schuster.simon@siemens-energy.com>,
 <dsterba@suse.com>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <memxor@gmail.com>, <kpsingh@kernel.org>,
 <matt@bobrowski.net>, <peterz@infradead.org>, <mingo@redhat.com>,
 <acme@kernel.org>, <namhyung@kernel.org>, <rostedt@goodmis.org>,
 <mhiramat@kernel.org>, <linux-mm@kvack.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <kvm@vger.kernel.org>,
 <io-uring@vger.kernel.org>, <stable@vger.kernel.org>,
 <martin.lau@kernel.org>, <yonghong.song@linux.dev>, <mason@kernel.org>,
 <ihor.solodrai@linux.dev>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, <bot+bpf-ci@kernel.org>
In-Reply-To: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org> <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> wrote:
> Thanks, yeah this is a good catch. I'm not sure if changing the return
> value in this edge case is a genuine problem, but I'll add `size == 0`
> checks (two of them) in v4 anyway, unless someone tells me not to.

Pls stop acting over every bot comment :(
-EFAULT is fine.
