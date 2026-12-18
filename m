Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559062;
	b=Z1SbMktIuEaT0ORyq/eodHBdKyJQIBWwpHLBvV/PDH7YUcaKmbOQwtzTnieggZnD5kEl
	 oXLLcf9+c4un7OuzGc5e+MdQUqu2wdJ5Eg/PA5t25gquA+08M0otsTxh7+WB60K5duWMI
	 dzMzChNIp+5uOH6SUQBuyMe22akLc9TOBf4PcqrQk6e8QieV8g/Ot0TBUiwk5WbYWF+FV
	 WPEQGA0AEPL02/SFH3jtzmr9VEd5pRZG2nCGW48MAU+lp1I4KF9vffdmGCPL2wcEstj7B
	 kCRxc/yVKVq5tuhoaQHT0QE3K2RNWo2EKTQa0v/UCR24bFpjCpNgWbdE09seDNXSvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HrTmnVn7U4OlMphc99QbxeC2PJUAzXFam72jhNm0qL0=;
	b=F/15R5lDHIws4eZl6epEhmWD2Ns1TSQGPK5/hSp1fUI6s/+ytLavThTuJxmZGRVKaaUQ
	 ZRBn7ygkg9MC4JQPrrv3qHwuEqbU6FfwFT0C1iHQFITx29LD21TH2lka/nvUum7XwbPW0
	 uhziK9EXOXm3cPXGjv9bFgOqjrABowxLY7gbRcUgUQMNbeV5ccZqPNcLWNVsJLbvjS8io
	 nqaLJ7ert8ZBFoKeTO51VGPCIG0EDvlnby3aARb2tyc6+j4K3mT0Joiyy8i3HnjHu+6kc
	 Z/crklHzE6IFhxuq5iPeQIoeXY0dyArRCwjD0ShthJuxOvH4qpYJZo9hXyFHzT9alUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gck7W1vO;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ED4606A69B
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 01:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40ED4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gck7W1vO
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2f59de176so993920b3a.2
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 17:57:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559060; x=1798163860; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HrTmnVn7U4OlMphc99QbxeC2PJUAzXFam72jhNm0qL0=;
        b=gck7W1vOEFfvVqbEnDuprYxYjB+/5bvjsnSqdKHaXymWSzlb+ufnO3SwwaPGPyy8wF
         EsUgs7HqZ1FeaCfa6pVCzkPjmuIS5uXqgKO42mrrIp2E1pvfpHfOFX4++8Kkf4wHx8fC
         OHmOVnjuyP1SykGFrJ/dbtheFaxYcS3jFZvUtqIeIOQ+3MtziETzLj0JzQl6RtEqvhqU
         5QkkKc6tH2E1ay3gZk95y1Yj8kPFrFvcF/Zs84Kl//CmXEad4vDHXH987APAG19SnA4c
         TF3YMjL876DLdmXO52yZME8orfN1Lrf8p00ULZXy+NPmijiXySi6+AWRg5vypec56UAh
         S3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559060; x=1798163860;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HrTmnVn7U4OlMphc99QbxeC2PJUAzXFam72jhNm0qL0=;
        b=kZseoapKUynmEOdHVeM4BoXwOgoyD5Qt1ffXCpxQFeCDq8ZxNDmrbyoHED9/GwGvSJ
         wS8FLP6QhiFUzxuggJmF19Dlu6jQI++mw7+nNwDN10QBK/Xb2GaFUbMy8uelKBvMqKG1
         Los4ONUSX2bj+Jb9WnQ7I5LYs3ac+Bt3cN4ugv2Y3VhKjb7BkcheI1HX4uQboQmehWpP
         XI7BJ8VoZxzE+yznW9ssKUVaToGv5eDN7AHW9j8d+n6m1xiqg4aQ12G0fXTXd+0kvQV8
         PSrX+ST9QBSNNma22gV0hgh9noFZ73U1FlphH3aR/VxtpO2SNRcaByjQuHAUPWRZzx9s
         4ZPA==
X-Forwarded-Encrypted: i=1; AL+hErF/sZq0WC3vlM5Mu4I+6p9MZh0mJ1bsIEvOyjiZBx93YV+rmRocEpI7eG1aBoyOYQiwcSrsMzGyLw5rBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF3W9tLRDlc1w/grLh6GADELHtYx/ssgXspNgivdh+Q0/8f9xHz
	QbBgJq7yYCgtY+tzi826GBrE4oJTHykrA34bQFGMFQ4pfIv5IAGnUNd7qPLUlA==
X-Gm-Gg: AZFdTZd95xh4LUo78uDOb3Ltp+mUk1U+rltZi7ZhXKDQhK64cBV+yvcor2WFQbSkN8m
	m//nfOwWHk13IiIxzYr+VxJO3xkCYnJ24ceABFGnyywqk/E1DDo9eLuW9Dm4HUkUuDKiuO67V71
	BtqtmuRFkiVcNfPOCGN1HZoT5LGyyLACExnEXTOKFf2f0V7SCEYQffC2QAshkgyIR8UHLyb1TGv
	RTrhTak+Fn7RJ9rO7G5svwdAwcVlNbRZ2A69hjYseYgHrjJ1LJlpWFTNW+EGW+HzHwFYYUSe7+6
	TZq5eONvkmkE1zcglHFd9GU6xXkFNSQeRMQGjEkjHUrqCS3ueajtBmNawLiHICApT6rEQ3G7fH3
	o/nfGet1IvXZs8sk4hcx4IhsH9CvEKQ20Hw49XGIZ5TuRKTot4Z7jX7lQWuDx6J4u28N/N6p/EL
	ZkMD1kGq/kRXrM1E/H68dnaiCFFfkgoUxpzAHheAwVzrsYo1Kwj/JZwv3KvAyBHxgE7El0s9dQY
	Z2bzMc0G1YlLjsoCgQDKNBeHQiNDvcYIc32osDUQwMC1yOOsj1HSPeHlxARrBAsIKpCY91Fsd5G
	BIhpMYCZZg3eQzw1Gqb9iIckb7yW3zHFgqHNGbANtJeYexcSQ47WKC9cWXoUOUU22jBegjU1UTV
	Rx9/qWlKTuWL5dFHrRxK7IlyOiQkC25cwBtZPuOvexwyE3g==
X-Received: by 2002:a17:90b:2604:b0:3b9:4b07:8b2c with SMTP id 98e67ed59e1d1-3b9701cadb3mr2925828a91.17.1797559060420;
        Thu, 17 Dec 2026 17:57:40 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm6076548a91.3.2026.12.17.17.57.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:57:40 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, linux-hwmon@vger.kernel.org
Subject: Re: [PATCH] hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
Date: Fri, 18 Dec 2026 09:57:37 +0800
Message-ID: <179755905719.2804281.14699519890138512172.2804281@gmail.com>
In-Reply-To: <3535d392-0cfd-4149-949e-4f7730798a9d@roeck-us.net>
References: <20261217142621.2183503-1-shunsheng1218@gmail.com> <sashiko-outbox-275495@kernel.org> <3535d392-0cfd-4149-949e-4f7730798a9d@roeck-us.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 17, 2026 at 07:35:21AM -0800, Guenter Roeck wrote:
> On 12/17/26 06:36, sashiko-bot@kernel.org wrote:
> > The teardown ordering bug has been present since the driver was added, and
> > commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
> > xgene_hwmon_remove due to race condition") left it incomplete.  Should this
> > tag be:
> >
> >    Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")
> >
> I agree.

Thanks, Guenter.

Agreed. I checked the history again, and the RX callbacks, work
scheduling, and FIFO-before-mailbox teardown order were already present
in the original driver.

The correct tag is:

Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")

I'll avoid sending a v2 just for this metadata correction. Please feel
free to adjust the tag when applying the patch, or let me know if you
would prefer a v2.

Thanks,
Yaohan
