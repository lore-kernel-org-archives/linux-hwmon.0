Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273910;
	b=v7GBrh87VpMgxI95EFZUUQinIeRRKl3EPB2IH7KindGcQPYehHHGYzp1t947BmYLXwi/
	 cxq3EOKBEbUUSI84SLJ2w0Ed1Wrnc/AfnjGiVjD2VXZS0rf82FgYZ948bQrYuDXR9VWBW
	 POEpRHHscT0x81Crhgu+nZT2Pp7qAP0nC6HZ8SUayNEeYIwc2FDixzDnVsNxrsXTsqqgU
	 cgwJ5c//wbnMVhAFaGQhODbDNp8nVP4yR3N2KOl/WjftBr9MjdA/byKKmfEHYnXXhkVNz
	 Nd/DlskpqDQReo0FDzY0dAJKtXWrvUPm9v/Hk6pGpvOia4j5jnvxfGZP+ironsdF0hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Wc3pQXDaeVpkTRFExPL61cfIUoBwHEjiu+7nbIrQvAA=;
	b=ckwj+N5FB7a07sx/nflKm+JkQEg6YqTn33dLeN/Y3HSMwtG33PM2bxam3Si1ir2THzNO
	 TEofy8YOD9GpG5vLzqFRBw4c6k3qWtQhFauSkwFoeKdW8jHtP5NyTAApSW2ulHkRP4F30
	 lqkNe5FtdQxn+JmJ+R/T1Gysr9Y2BIUkB9ZG0dQPxXDBroNP6lAjTddcK7d9ro5uLbcBD
	 Hhved7qK5smWFru9OD5PI7sj9pWaRcHg5TVdij6Vsvy/vBxdASd9yU/cI6JQz4Z4b980/
	 DDM/mdpZnlZIM/7Drq2ejYbGceKZNoDOg98jrwpXpERP5pnExI3wyhLfyITrHv4KgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0GhNIy2;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96F7606A31F
	for <linux-hwmon@vger.kernel.org>; Sat, 26 Dec 2026 08:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0GhNIy2
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c56b64846dbso733087966b.1
        for <linux-hwmon@vger.kernel.org>; Sat, 26 Dec 2026 00:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798273908; x=1798878708; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wc3pQXDaeVpkTRFExPL61cfIUoBwHEjiu+7nbIrQvAA=;
        b=g0GhNIy2FUb50TkiXBHqveFy+NGgskrnNyzjcDB6CrJGYMsmt5VFTnodpl6cW1A6MY
         36N+QVAYXHjmJ2zM1ystPLMCZ+Px8WQlQ23rGAenpmqsfGbMOFTMA3BA4ZxU9Wjqpy8R
         pUPRFQo49XMObLxclE3YudSwteTeqa6nLUpzl5Wyb9GJtBZ9EALofoVkkWxCjA3GBC8Z
         HivLlupykES2gZh7K+xsl6kqcbGXyP3PjIcelbKWX0cPHGdZs34+5TZhvrvqYcLQbN2Z
         n3L/aVVc506ajbk0jMDc0TkQ9wbQT6IiNtq37huhJkmwWTDiLiHbdqr2P9whiXGRMkmH
         OpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273908; x=1798878708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wc3pQXDaeVpkTRFExPL61cfIUoBwHEjiu+7nbIrQvAA=;
        b=ovwdkSacQOycW17MFnlV3ihCovtnN9lLc5dKYsDApuKe2Z8SlAAFJSj/1JmcCKHO3Y
         93b51Hitkn6XWnvZWccPUiw6meoaik4+4ttMBIkUuw/VAppjwHXo2ScanmIDUGFbKTwz
         1IZ28fwN6lrZ0XHYyMdekALgpzmh0Qh8CgNds+0wrWx3N4z2or9uxQGXE4jXRfKc4vSa
         of1kirtVlBGR7KK9UnXRBJG1ysfYiTHfJzZb/TU8tQ66/lX4IUNXbYFJi+R0YXVjzA7Q
         EhuSP7F2jNtIeFfGhtgW2YfEWk6/8HiAn8kywdfD3ygps0KAqkkC+iPwhlp+zRRBVMSQ
         /8tA==
X-Forwarded-Encrypted: i=1; AL+hErHUs73bkZFZpGxnXzxf2lz3MCtgeZc6fl0h6wMr/3y6PYGhuYnGtbX2/DSjAXDzrqsUWtinJpmxsBwihQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhpWiV3Umla6rlyjpRMLjeyUvknxGAeyUI7lQyAvrUCbyJoLMs
	EaR8sXw5DuB51ZMRDAMnJ4gfL79v1eTWBvJ1gFI/qm4SHWiNMbjTNvUc
X-Gm-Gg: AZFdTZdFGY7bE80fCpXJCmQtcanjFBBYJsp5d7etvbt/5Hil4ufluwwtAmm6SvOhfwh
	z4/a986168NtriehY7+WVxYvCD7kStAsYYqQ8tYoMvOCQbLtCeSJR0E1U+hJzTTVrYHFVNMUWfI
	+uid/k1nAHdbieCkzGrc/B/ePY+eKq2CQVaazW85ElS+nHh64UNSksblVhNVntecFsVpetrXT0j
	QBklz2US3HCIos+FkgWCw7T4b2diFZncKrDVpnZrty0+55JJSK97XIEPxqrTsAtPdqLOvRoT1oI
	kZo3tDzgGvoLdgNamAJIftNFgvA5JaXLycoAeo8o5kCzL3VcowS208tk6wOm98d8Y8HDwNnKNmA
	vo1AZmc5knVSNgctdTTSjQRJ9rBepso7gt6ovoaT/imJs0H0AIgslcWV2qWYNfyK7jyHQbb+Ohe
	c6QUptE/TS4x+epDq8dmouSuuyPX+nDLTNp1XbTdapQxf1UkZa7kLW2fDmGIlUkdGilNBrOBlwP
	1p+pTwMOVNSCA++lvvJbF5wAhWCrDOgXjh0DKROJqrqV8xi6Yt3/XdAFe0ivLQLMu9YSBM2dGYk
	YD4WDMlRqo5IxmAF3Im59SIw+B60Kf3XuGd3Qv4jxpmN2rG7WgB8vkM=
X-Received: by 2002:a17:907:7d11:b0:c55:96c1:b1ec with SMTP id a640c23a62f3a-c59e12c22b5mr940340866b.16.1798273908030;
        Sat, 26 Dec 2026 00:31:48 -0800 (PST)
Received: from CachyOS ([85.153.238.143])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm564261966b.60.2026.12.26.00.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:31:47 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: xzhangjr@gmail.com
Cc: linux@roeck-us.net,
	jm5905938@gmail.com,
	ricardo.neri-calderon@linux.intel.com,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: Add Ximing Zhang as a coretemp reviewer
Date: Sat, 26 Dec 2026 11:31:05 +0300
Message-ID: <20261226083105.3123229-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226073547.11679-1-xzhangjr@gmail.com>
References: <20261226073547.11679-1-xzhangjr@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ximing,

On Sat, 26 Dec 2026, Ximing Zhang wrote:
> Add me as a reviewer. I can review CPU hotplug and isolation changes
> and test sensor removal and recovery on my Core i7-10510U.

Your fix for isolated SMT siblings and your review of my
documentation patch were both helpful. Happy to have you as a
reviewer.

Acked-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>

Thanks,
Asaf
