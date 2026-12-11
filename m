Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999261;
	b=SWKFwhQ0uqwW1ADYyaUXfFn+yMLnb/B11vnDauC3zsEd15FZjETlPPCev8BVpfgLkbO7
	 6rFRpumGY8ABTq3I4I6ZVtVyck6bt1BuYTs9UKpkW+oO440h9skFT4yPvzAx6zWYec3al
	 iJeSEHXdo7aILNIcVL9vLeA7yPvh/ucZXsfnRa8+2pKx5ASREcvmbb6YT1iHVj172O7Wg
	 jwREpm/xJaqdEM2b110U89wPzFT5j+Bo2RPiEdmx8YKWXpMlpRXmACVCy9O0m/QNNKSTZ
	 laV+/UPt7TqJvUxeQnSMI96608jCCKvl1tvfmzySABSR+XbHRpr7paqLMik/JwtNeaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lM8XJ9/Elk7givgIEsuYXxb/mmycGiFaWsS9VleB++s=;
	b=HKqJnoBivI6TDpsyNNCYhLKxiF0CNSSCxtighBrjaE172Fs9TsRHmWNPbsRmSG0WAQe2
	 k2yEmhNowsfFmi79Nk3PFWphJ2whs5kXpubnBmLyPIz0uGDFQSQwjOyuORMqg6BzYfPR8
	 TltmzcR/ukpveVQxVX9WL4KF21bvhamuvz90IKp8B1PrB7UqW4JPUPyfLABAvTxIsO/4q
	 QYar354qeOa23S50G2KOWvXsdves3B/uAZ5mh62s1VNiCjwDAcv8qiQVPDyc4wduwm18r
	 9wKmwTDypf2JAERWHmZlxyERAnL+BAA+t0f5wyO6o4DDUoyrMEHSNkTS5OrGq2Ce8TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNAzVeTU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7B8606A334
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 14:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7B8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kNAzVeTU
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f066274caeso6287475ad.2
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 06:27:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999261; cv=none;
        d=google.com; s=arc-20260327;
        b=oghVzdGs4L7DgoS/4dmnh3wzr0GCCkGATQObUWWDAkM6IHBSuRtvy9uIQkGzos1MSa
         hyjDi9PX/vwfCwkmwWQ9ApwwAdyDi9E8OYnR6yRd2V5N+4yI7xDiUkivSwvQ/yXGJzo/
         TLdOvlJz98hhEkUFRUAGah9fBI48/zuWJQXf5ivC9Z40ylnZmr95Ph/eBTlOZgNr5HX1
         xiUWPnfa5L3UJgXhwjaqnlT0g7H5/gNB4AuHmSKFCSuCliarl1rDLZa9jJbktHOLHmi0
         ktStF2ItuQRZbKbe6OI+a9E9L12HTBePfcEa7ghOOgxzItSO+YcbJEVKiB3mSOkwIw6L
         uqlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lM8XJ9/Elk7givgIEsuYXxb/mmycGiFaWsS9VleB++s=;
        fh=gnZ2HP2htvbB+EH9Ilhm3rVXJVPiKbeTeoQ3VuSy1VA=;
        b=LuWZqxI3VbOsaY2VWEOhKr0X17R9F8I8e1Bsfqc8eInjvBZ4qmc6+E6Fj3O/QzwACF
         zuxTLCWntS5byKbAUDXYNo0K5i4lRmr5nxjhDfy6bFTmoZ5WZSy21pQuculp+p80lbLZ
         5bwFH/J8r5qsidgJiKpZCAFJWIMJM2EhcYFm/Rkr76dSLK3hjJ7Fb6OLI1t2ZK6qWk12
         p8u2mI370pW+pc3QcDs8iXEcmkV51tWeVj+Z+jKxNZSL9WVQPxSjyl3j+EmW973QWOSO
         o8p3CCB7cKu4uM5mV4UgGqM7IYr3nOrImo9SQDC7437Oga29YeHIx/As8YWp4dfTTGYT
         +imQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999261; x=1797604061; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lM8XJ9/Elk7givgIEsuYXxb/mmycGiFaWsS9VleB++s=;
        b=kNAzVeTUgNqQZuFFIQfCXD6PxvUQ73CrnjYpLpL8gB97wlk2K+9cIqh8di8PiiAbEQ
         9zW50BDE+bm8HgEbc66RMEomhBakVOp3GKuR2NcPzG6eGmtU6SdJOJi/F5fH3ljCU47p
         kmK/gsksvT29tpJ2wLNk9SDerEb8k1r8hFZB7S1bnuS7I2KpVTokmrLj3bqXzw8YAXED
         tM42GCUXmxEC8AWeiaMmUeMiJneX/tNOw+vuq+AHkjxNP+B4pIlSK2DHMZKbG8o6TFP4
         K9rwoDN2Rn2dq11mjXtFvQzoODNxNTx9nIh8IwY0qQTZBSgEzh1iNsVgmtBcbETrMaLm
         AQFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999261; x=1797604061;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lM8XJ9/Elk7givgIEsuYXxb/mmycGiFaWsS9VleB++s=;
        b=ra/xsyjTLbR74+TxlDuj5aU98dthb4qcIbFoRjrm7Q40+6Kh/QunjDLjvQA6p+sNOY
         Eh1f/8BEfbMyUC7QpHiTkYxNWQNXPRkRvh/HhpFtKU83keJEVCfX0vLNhk0PDieIDvrq
         4/ayTgZE6MsoGfYMf7vCEz4bdIy0yf8DuGE2HwlSHsPmlYBS79TZ3c2GIZyEvDpV5xUr
         dfN/q6FWzy1+iT/vr8EliHK+lvTs1B7YYO70rPzXjziVsAHiaZqRXjeaNzd6o2u8tugS
         xMYIEH5dFquSpClzxiRJaXU+GzJL5Qlmr5sV6JJZ2LNTjtwd3x0z7PrNnyLw/QPp593e
         WvkQ==
X-Forwarded-Encrypted: i=1; AL+hErG9DJOvBLy7Y+nrmEjQyv9isJNaFB0sh/HbdTzDXvFP4E4rChD1cuzE7Iu7uSrFj0U+kovN3YoIAdEVTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYOTiOCbPZESsmNI/OW6D6EuyvcuQ8ByQOuuZgM8QyEdkfgPfq
	y+1Aqs/aiFTNSjL48usf0kVBYCNQsswm5QsodMfwIGULoIRkmUgmcEP4PtXxFH7KHES+aXSKYCe
	8W3eHPR8m5qhAzObsQaVn35rsTD83bsyfhT1GGR4=
X-Gm-Gg: AZFdTZdxnrPLmOyefrdCL20Gtuy1J0CZMsBoqLBg/5EIxaVcQwSlJgwaYkjmxIs979d
	Umo/4j1+2CMICW5M62dWUOvwG+TN5B8YNgn1YBde8J00F/QAObRzhjBhKBcTeO+P+DIRiL3AjS8
	36sdQwLav7AbwDzQZlHxgUSQJzgrXRrcDF63093bwCxtd1PqfGY7gK8S4IcxnMU0lk+GRm9WFLs
	hVd9Qb1vW5DKyxcKSTo9OjWREnOgdyvRVjdEHyeQHIp6xQ+ZASUW1zXec3IA5Tm+UZNNFM4lkmO
	8JPFmV34oOGuSQx+Vqs4L9WlhIt/xuop4s4bruLEbcntPvOi8YP7qi/PLo0EdmILPCBB19KAHJ6
	LlAM/wJP1178axM5LrFqXJ4yyiw6luRmQB/jzZFmBaAp67oOO6uQa18auz/nixm0rxcwoXHrhj8
	q9OA==
X-Received: by 2002:a17:903:faf:b0:2f4:79ce:2ad7 with SMTP id
 d9443c01a7336-2f47b8f4815mr28627475ad.32.1796999260485; Fri, 11 Dec 2026
 06:27:40 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <BC9B8557-1ABD-4CE9-804E-E437E1D12B9F@gmail.com> <ecf753d2-8bb8-41f6-8735-aabf0c87f2e5@roeck-us.net>
In-Reply-To: <ecf753d2-8bb8-41f6-8735-aabf0c87f2e5@roeck-us.net>
From: Eugene Shalygin <eugene.shalygin@gmail.com>
Date: Fri, 11 Dec 2026 15:27:29 +0100
X-Gm-Features: Aa3M54obeERNaFkexLlfOwniFzEIruzWn9q63oI9k2vA1lz6_pzGrzuBExAGdQk
Message-ID: <CAB95QAT+-JXOsjuH7xEoBsq50rMcBxgLp8J6PZ37tNnBTEPFEA@mail.gmail.com>
Subject: Re: [PATCH v2] hwmon: (asus-ec-sensors) add ROG STRIX Z490-A GAMING
To: Guenter Roeck <linux@roeck-us.net>
Cc: Mario Nuevo <marionuevo@gmail.com>, jdelvare@suse.com, linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi G=C3=BCnter,
On Fri, 11 Dec 2026 at 15:04, Guenter Roeck <linux@roeck-us.net> wrote:
> That patch is already in the mainline kernel. Why do you resubmit it ?

Maybe Mario missed the emails from this list (5 & 6 of September), and
I did not expect that such situation can happen. Sorry.

Cheers,
Eugene
