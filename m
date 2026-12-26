Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316405;
	b=ZwVQ1j6uAAGtm6O/LvHwwmhOM6x1ofIEJD8ukz9IeRn8KJApIigTEceNkVvphjSkpc+1
	 vDU++T5ArWliqZXq1D3xAWHKsBlSbersjXs3bLRy8MD1qWCGHJ/01kFbDgQFczDRTpQ4Y
	 DCwcT31rmia4K5YwpVg4X5ceYhMI5i+oWAXyWAr87Cb/aJgHGOO7OZazPmvYaJ0jt5G3/
	 Qakx5bDvE1DhKi+kBRXrJMu0CAsvHeDSTS489NRZKjp8XXM5VnMsxxWNcq1bcWeFKb+tb
	 ml72gFFfUhbWEXbjrSfvMPNtzxAuoitgaop1SUjeRsFt7HWr2ruvzmAuHYKtqlkyHXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
	b=OqSO5KmTRSUfY/FCnj9eCXZ92mq6c94g/eZMFY8CbALsyQqNJYhaa2C0Wri5JpMF2kUn
	 +ShkhTqAvEa5eH7iBMTA6OcnbhIyv8p1/JQw2N79OdprfHuaByHaYe/AHUAColPShQUnA
	 7ycmAMlYMehfMML8U8RHl0NFQOV1pmIBQlICjUwJDZYmHOS8BJ1P0w+3EGiuUua8Yva30
	 BFfCV5L0/IESRsbrT+Zj1B+FMjUejkADFBSLem0IXOYz5+gG+BLhEUmbYPL8zUy/ZiL/V
	 Ej9gjnWGMw1s4TazNaCEVyYj6sSuwEYm73wT4uLrv/UOAJ9jk/+YQ2jAh1ZftTluzMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wyAn7e+v;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC5E606A320
	for <linux-hwmon@vger.kernel.org>; Sat, 26 Dec 2026 20:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CC5E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wyAn7e+v
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c526cd606f0so550354066b.3
        for <linux-hwmon@vger.kernel.org>; Sat, 26 Dec 2026 12:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798316403; x=1798921203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=wyAn7e+vXQRrdW+yBPd6csyZpYrlDIK7m5Z5NJIFZCeJrUoaxSyVHcw/bDT00bTT6w
         dI75QER+yPNHdx6n2ihCaeYl9OThzLxUWb4aaz4+CsDRD69eZJge4akKLHOiuJ9FJvdo
         fGNt7xYbPDI1ldG4J/pIK+Z+vvzDqSA8iWLMyd/gcpyDJr+W2+7TPYapeu1MucSLcnc/
         0d5SFe/PYcJLlQyKdCG9Ase6fYwulOwYVjfMqOAiXNno6d3lGyLmdjrfLFHM9gpyyUwO
         IJ9K3gH+cUfVHAtWoRZU6WePPaw4+jTAB4E5P4tt+je+OY4i+bCe5DaJWUH7z/iWTXSR
         lA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316403; x=1798921203;
        h=content-transfer-encoding:mime-version:message-id:date:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3IL9KZg1zbRaZrcAxQs1f0YOmV7myfIkzDa/DwSgX+k=;
        b=Nst6K8qrJfA20jx3E1ksZua9F5cYpLnkWL7ka7TQfK6deZ0dez1+Wi7R9M5G+IvU6l
         sGTbfVaXOJzEysvb6mWhpINwBeC86dlp3EgKQtg7dTP0n92yuL2U9RWM63KQ2A1iSr6p
         FToou+90VHTTEwZ3PToSQd+UpnA52Q9CGADq8PG6kE9QoY7CMZjvCpiuPRviCIy4Lz8U
         hZ96tdVq+j9DcoH8VYfO91rOsxYPiEvzxSuvew9gFXcqO4Fbxr1D2VSob25r8jd5Hxe0
         nrW7rBUZn21SwxdL9s7C48pKtKYtdJKeofDC8k0fHUWX48i5xZtwVsMVsdUgdBkCVH2P
         DZTA==
X-Forwarded-Encrypted: i=1; AL+hErEh2T5U7+kGw3M8ePb0Uh8nu3nf++68cQ7NcbWxPumxrheElEE8r/m8AqFnPJdNPRPMfClY3INEIQPjRw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFo01QP6Oq/eMqmYqc/xB+e6vrCf/RYC3cRJMsqEmoMATp5JeRb
	RYTP8rYr5hgH4B94Q7mpcelpuoV+O31LJK24RaXDuG/28kasnb/ZH7XGKpfBWgvDwQ==
X-Gm-Gg: AZFdTZdikaVh2aieCxgFXWfMTusjmfZVclHOojCKPC+g1SVbrYyyY09c2/cgCdi1a/o
	Avp4QmuliTtClItSoM9amX9FQPA8cvyqW0e+vrl/NMQ5wMW4xwW1o1VIyw9fp22b80JbsvEPwfm
	OLdTprETrJ+JRnkyxhWHlZOuRDiYAos33vsTWCYlL24FecUQW14ADlN5K2z277XXeDq0bYCrKGU
	5v3TaqBSB3FcDw4PWSP4+a1rYJMpfopHDsn5mVhqDJrP7PVN3LzvVrSL8YdOT/JAKUU2FxaowT3
	vZuBpgQ/Zr28QAq6HjNm21lBBoCyk8VGTjF3VASQfQaVMc1tN4qMJIVKlLQd9pdl5bLPdrycTTY
	iN+EDaH34pIjqZjXqeF6UFd8P89d/ARhnS1ll7jdnl+LnAOXR7mDhRZ539Lhc9HJQW80jIvzSKW
	m9ZvBPpvfSIbxhssCH0BKt8IbqF0NNqVnyiWjuknoqFu0Ol/LlU+nOGzKZ+esjDEQpKdJ3eqtUT
	iKAFLsA3Mv1AvwM1PpCZQxp6B5y1CuXMQ3SEMFioCUN6umV//9GPloiLvB4PVHpq96MxFRl0XLd
	RGjURdmL9mjRVDnyRpaT6ufmNmxvfp8KyO+inj4lXZQsVnoiaCMtKKFDCtwFy0fHyMs9jzwqtFg
	xq2VhxQiYrZzQiaFzkbeYuFJX4B1inY00IlVVvNJbIe8JePJ7phHTrJMhJjMaNB+6NTG/XRPB1J
	P12hyc1l18E1OK6yDXwk+oXN4KW6c0MRnPH9gjBBVUiKUC1mzJ91TbefAoyUw9luq4RtMHM6grd
	zDco2ZddlCPjEr+9Oq9PEbzopa14+7sWwAXLs1jkIqeE6vOEuBHJ5n0Wn2Hmvt3ZFYeRjsD1bt0
	JmP+MSHWnbVA3pzFVyvr4d9hqHXSUyzEdMhmgXI6RrG+lgpmpnSgtHiwqwLrHGgIMJB5N2vOjGY
	=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr933051466b.13.1798316403509;
        Sat, 26 Dec 2026 12:20:03 -0800 (PST)
Received: from [127.0.1.1] (p200300f247324800dea632fffe500eda.dip0.t-ipconnect.de. [2003:f2:4732:4800:dea6:32ff:fe50:eda])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec4fsm629176866b.74.2026.12.26.12.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, ath12k@lists.infradead.org, linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
In-Reply-To: <cover.1798010044.git.julius@bairaktaris.de>
References: <cover.1798010044.git.julius@bairaktaris.de>
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 21:20:01 +0100
Message-ID: <20261224-02-1252274-julius@bairaktaris.de>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 13:21:08 +0100, Julius Bairaktaris wrote:
> 1/7 and 2/7: a radar hit that the firmware reports during a channel switch [...]

I withdraw this series. Too many of my patches are pending. The radar
fixes will come back first, the others as part of one bundle.

Julius
