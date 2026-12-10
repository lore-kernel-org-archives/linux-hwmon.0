Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894926;
	b=UmGh4FJp8saGSDyQxt0EqNr2gKlH/Ojibw8Ux5eZ4KvrZTF+niOJHtk9X6wZ83PNp0Pw
	 LgMZR4OVULdYdNNc9j+56Qc0uAL1AcDwc9nE4tkRRG6ZTBo1/nr95yw8U/Jek/eNW5wDg
	 BtiIzPcpaHHnsJDpwX0iLlC2NG5PczbY3G1+o04SmtI6vnZwGfMaRiwGdVy2yckzgAcYX
	 qW3DQIfgb9NGAPlA3FX9arekrgicx+/jyZaVCNUvwEFy9hTlWI1z9rghpMH33AFUx604p
	 VJfDAMM4ksDWzFf3O7RscLckWNZTbKO1jtXfhyA5QumgmmgGEmetzRYzBJQW3B+gWWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894926;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
	b=ob8703aK3GswgZH8IKTQbh7jMH0MqS1bIvD9g8dhOO8205FvIE4VnINh+ngaDbwtwd6g
	 0ZgL1Pdbhx6t1yci1F915GUYncLKl1LeOY1RxCNtmxQNcyjI9ZRYKfz7W40XV/VlAx2Sg
	 Z5b1z6ZDsL9kSmgHC2oCeFd65DXImkE6/KNZ5QnqSRC9mQFeWQ2HrkQvB7h6Q0jhtzN1T
	 n0/KpIBuEc7aSIXrbbss5rPyTysrIfrLs9Qi/7kGol4sSJGLGJz9kB77mWMIeAKX7a4Kg
	 07aJh3Y5ahtTSqZt+xoRy0mCfgxy/JUfvDibPBcXyylQ99Svr4tS3g8d3gxZaV1Owrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G2R/ruIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9fFl84H;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BFE606A323
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BFE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G2R/ruIH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9fFl84H
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OCCR3749417
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 09:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=; b=G2R/ruIH0+dmkjKw
	iePbB7osz1NwTeoMsRgucQbLj+5Aw/ClguRsEZlB2n3BEeRBGDfDVjSDAe3ngv7A
	w/Qj3VkpFz6nC4s6r7l4y5qZ1iPqwRd1vrb8eeHe7fZa/Ja1HSccIKUNrxRCSk3m
	2QhKi8CuIQDTktib++72XzfiWxKLHd1reVeHJ1TGbKpDxOzBHWl1NqhZBn2FC6fj
	+Fl8nh3Yf0m40bpWJoOu9vLopN35jxZPi/t02DpZPMoSsDZFSpZuqs38Qixirf7u
	mXFti16+rBYipxajDqnDqh/Ft6RkV4ya2q1Hw3c7i98lbFGfmI7Q8OFimF07oCHF
	KbMZaw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnpgfkj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 09:28:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949664eec1fso45539285a.0
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 01:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796894924; x=1797499724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=D9fFl84HvUtB97VzQ5kgmPaMcC1t7sdi+kopdtf01UtalnUL7zdecWQL+/N5aejRco
         tNasz8quWAYrVxWdOVUpMv29cO9wtklVXWEJud+RTWdY3A4ruUdjeKmxIyVG2MgTb2DB
         T/zxUEgmRfD38CG0ty03R3AVgYuukFodipEFR7/VF0sNsT7un9F6aDt8a51Ir4EKlmXL
         FFgpqouO6tBYFF68xY20GcHUC95Q6TcJ4VZHNMFR4Aju9Og74ONeEaEZEowcfRvoMwAS
         Zj8NAdZ54MQpTj78FW2+ErnrHh0OMc1nP4QzUVdPitL04yoBXU0Hvn29m3rZf5gzhjI5
         oCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894924; x=1797499724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=SttpZzDgDRYpZSHO/eW8NQjn7BzoNMJM1UslnOrwZ2ajVvAL7QlTu9CWPC0nWC9PJZ
         XC6yOniXuqMYkIY/UD7VWKinOnb9EipXqSM5Shh+um4logJQDJkm14FJ4YFkuAwEpa7i
         zkv1Ych/27D6oH1Sy1sePJSZr8tPJbtdzGsbri99IWnzie1i0ckWuqSEC27SetEeIGFB
         Rf6KjckdrdfS7rQZsTePKFXtdCBNadRC93udWlVLYltxdph8NmF2DAS8SZ4pp5XO44ut
         ypAAO4HLHK1P/qGzwx8sLkpBzG0fz6ZMrdmrBkVlZSEMqAZaVp59m52G1CIhpNOHi/5V
         s3jg==
X-Gm-Message-State: AB4q+uGflvqXXgOHqFzK4RYDeDe0hZhltqFUGGYX2v+i0+Rr6TxsXD/d
	eq00taBFyaORMG+RO2RBzjnoGP48GLvC7zSLrUfrxt5dCmfQBiUaGu8V6/4ek+DNHjgyM6u5wdj
	798uyXXtbR58X19XjiZL0RtOkeoWefGQB+mM43o9Opbxff6LhAaki222GPJECeBOKPA==
X-Gm-Gg: AZFdTZefBLRNiejlzrVfyI29NhIpDP46mZUrBUjb2W0kRb8FDA/3z+pc3UQWCodL8Jf
	LvmC+71MI2jvIPc+bnIriZc+2BoWtdiPi8dWhTsU2bqG2HhHA7eVTsjhl1japO/g5ZUpuDSVego
	jT/i64dKb6eIupoyzhwfrbSKp2XLSyY/3sD1B66ymqtCBlBHQUK0qL0X2nYu4ZHKASiPwL/jxBL
	z0AFUPTV5cgq0SpvAJd/v9JwJBSJW04ee1+vgOd/we5I//Y393nRnmdCx9OqpmBIl4xuPDT5407
	y0HLXnYtWgIDPg9K0GR4yFUofi9/km84vwxHYLoPcQ3SqxgBEs/KrDLoR05vXrmjFMzDT7OA7m+
	cP7ZnpzVub8a/NjOJ5jLgxqHAoD/rOT+8VC2Ce4moa3Q23nr24q8jx2EMNDPTKpLQTnJ+7hY=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603428785a.2.1796894923619;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603425485a.2.1796894923159;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm1551009a12.16.2026.12.10.01.28.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:28:41 -0800 (PST)
Message-ID: <994349f7-a759-49b3-9095-2faea7d1415d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:28:37 +0100
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/12] arm64: dts: qcom: hamoa-pmic: Enable BCL sensor
 node
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-3-50b9a8c730b7@oss.qualcomm.com>
 <43a57f69-caa2-4943-90a5-729e0f378b21@oss.qualcomm.com>
 <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfXxl5x28Eo09rn
 60dZjAUbXsL3mA8Ed1/lE3UNnxH/rL+ap78uXfdMccal8I3LLUwb66F0BXH4HpS5N+zIu9aMTuQ
 4lEaTplj7MNRMn2BI9OTk6zbs9yBxg2gqaPSo4tQLQq2Ln2mDc0M0g4ZzA3i7bH6yPBWolTCQ1l
 MX3Zpy05frfN53YM9zEVtf5t2s4TCHo12NkXlGewYeRBh7OY3UdZlCW27ahUVxL3FEBi9pSMDqW
 G64HS/vIiTePThzArV1XlyicX5pnXJSD58so65KCuFvwmYZe5ZcPQWXx5lKXWDqRaqmNskuEvVq
 mAtxQ5nRXy636kVwH26cw2QX6qJ8gHkJdP/8hma1Mrrq9fijAQgieEv2AIeepKEqMKGV0aM7lA/
 GnjLJ4DU8GSKHfQaXW6Kb3iTzta6sb1wNJvzkXC5cPluGSiIqGF2/4yT+b7UR+nNpaiVwtXv73e
 YJfNOOZOmi02MmSIzvg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX3v1McebPGDcr
 h+TUoj/fCj9BXUKFjMucLPvUn4iuuf6a06wqebqQE8Q1gy7KCXW9PML47BaBUMTXqzkiELgnnmg
 9HAVaiihMxSRP1f63ZXvmBctJj82ZzU=
X-Proofpoint-ORIG-GUID: G1c6esHO1yYOAxM6dkJf6iaCXLGCcWhk
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a70cc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=AW15i_MncHusRlzj4UIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: G1c6esHO1yYOAxM6dkJf6iaCXLGCcWhk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100037

On 11/4/26 1:40 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> On 10/19/2026 8:21 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add Battery Current Limiting (BCL) hardware monitor node for
>>> hamoa-pmic. The BCL monitors battery voltage and current, providing
>>> hardware interrupts when configurable thresholds are violated.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> @@ -674,6 +685,17 @@ smb2360_0: pmic@7 {
>>>             status = "disabled";
>>>   +        sensor@4700 {
>>
>> Is it not there on the 4 other SMB2360s?
> 
> No. The BCL peripheral is enabled only on the first SMB2360. AFAIK, the other four are used only for USB functionality.

But the hardware is surely there?

What decides that? The hardware topology? Please extend the
commit message

Konrad
