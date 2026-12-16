using UnityEngine;
using System.Collections;
using Unity.VisualScripting;

public class Sord : MonoBehaviour
{
    // Start is called once before the first execution of Update after the MonoBehaviour is created
    public Player player;
    bool hit = false;
    void Start()
    {
        StartCoroutine(DestroyAfterTime());
        player = GameObject.FindGameObjectWithTag("Player").GetComponent<Player>();
    }

    // Update is called once per frame
    void Update()
    {
        transform.Rotate(new Vector3(0, 0, -1));
        
        
    }
    IEnumerator DestroyAfterTime()
    {
        yield return new WaitForSeconds(0.5f);
        if (!hit)
        {
            player.fire = true;
        }
        Destroy(gameObject);
    }

    void OnCollisionEnter(Collision collision)
    {
        hit = true;
    }
}
